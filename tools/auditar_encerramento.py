"""Conferência independente, limitada à imagem PE32 do editor original."""
import csv,io,sys,struct,hashlib,re
from collections import Counter,defaultdict
from pathlib import Path
if not __debug__:raise RuntimeError('Execute sem -O')
def sha(b):return hashlib.sha256(b).hexdigest()
def read(f):
    with open(f,encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def emit(name,h,rows):
    buf=io.StringIO(newline='')
    w=csv.writer(buf,lineterminator='\n');w.writerow(h.split());w.writerows(rows)
    p=Path('encerramento',name+'.csv');data=buf.getvalue().encode()
    if '--gerar' in sys.argv:p.write_bytes(data)
    assert p.read_bytes()==data,p
    print(name,len(rows))
b=Path(sys.argv[1]).read_bytes()
assert sha(b)=='e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07'
def num(i,n=4):return int.from_bytes(b[i:i+n],'little')
def u(i):return num(i,2)
def align(i):return (i+3)&~3
pe=num(60);opt=pe+24
assert b[pe:pe+4]==b'PE\0\0' and u(opt)==267
sections=[opt+u(pe+20)+40*i for i in range(u(pe+6))]
def filepos(rva):
    s,=[s for s in sections if 0<=rva-num(s+12)<num(s+16)]
    return rva-num(s+12)+num(s+20)
cli=filepos(num(opt+96+14*8))
assert num(cli+20)==0x060001f3
md=filepos(num(cli+8));assert b[md:md+4]==b'BSJB'
p=md+16+num(md+12);streams={};lengths={}
for _ in range(u(p+2)):
    if not streams:p+=4
    end=b.index(0,p+8);lengths[b[p+8:end].decode()]=num(p+4);streams[b[p+8:end].decode()]=md+num(p);p=align(end+1)
t=streams['#~'];assert b[t+6]&7==0
p=t+24;counts={}
for k in range(64):
    if num(t+8,8)&(1<<k):counts[k]=num(p);p+=4
width={0:10,1:6,2:14,4:6,6:14,8:6,9:4,10:6,11:6,12:6,13:4,15:8,16:6,17:2,18:4,20:6,21:4,23:6,24:6,26:2,27:2,28:8,32:22,35:20,40:12,41:4,42:8,43:4}
start={}
for k,n in counts.items():
    if k>43:break
    start[k]=p;p+=width[k]*n
def at(k,i):return start[k]+width[k]*(i-1)
def string(idx):
    j=streams['#Strings']+idx
    return b[j:b.index(0,j)].decode()
def blob(idx):
    j=streams['#Blob']+idx
    n=1 if b[j]<128 else 2 if b[j]<192 else 4
    size=int.from_bytes(b[j:j+n],'big')&{1:127,2:16383,4:536870911}[n]
    return b[j+n:j+n+size].hex()
expected={2:100,4:1554,6:1421,20:8,23:301}
assert all(counts[k]==n for k,n in expected.items())
owner={}
for k,h,off in [(4,2,10),(6,2,12),(20,18,2),(23,21,2)]:
    for i in range(1,counts[h]+1):
        a=at(h,i);stop=u(a+width[h]+off) if i<counts[h] else counts[k]+1
        for j in range(u(a+off),stop):owner[k,j]=i if h==2 else u(a)
sem=defaultdict(set)
for i in range(1,counts[24]+1):
    a=at(24,i);r=u(a+4)
    sem[23 if r&1 else 20,r>>1].add((u(a),u(a+2)))
types=read('inventario/tipos.csv')
matrix={int(x['token'],16):x for x in read('estrutura/matriz.csv')}
assert len(matrix)==sum(expected.values())
for k,cat in [(2,'definicoes'),(4,'campos'),(6,'metodos'),(20,'eventos'),(23,'propriedades')]:
    rows=read('inventario/'+cat+'.csv');assert len(rows)==counts[k]
    for i,x in enumerate(rows,1):
        a=at(k,i);token=k<<24|i
        assert int(x['token'],16)==token and all(matrix[token][key]==v for key,v in x.items())
        if k==2:
            assert string(u(a+4))==types[i-1]['nome'] and string(u(a+6))==types[i-1]['namespace'] and num(a)==int(x['flags'],16)
            continue
        assert int(x['titular'],16)==0x02000000+owner[k,i]
        if k==6:
            assert num(a)==int(x['RVA'],16) and u(a+4)==int(x['implFlags'],16)
            a+=6
        assert string(u(a+2))==x['nome'] and u(a)==int(x['flags'],16),(k,i)
        if k!=20:assert blob(u(a+4))==x['blob']
        if k in (20,23):
            assert sem[k,i]=={({'set':1,'get':2,'add':8,'remove':16}[z.split('=')[0]],int(z.split('=')[1],16)&0xffffff) for z in x['acessores'].split()}
def typedef(encoded):
    return ((2,1,27)[encoded&3]<<24)+(encoded>>2)
links_raw=set()
for j in range(1,counts[2]+1):
    x=u(at(2,j)+8)
    if x:links_raw.add((0x02000000+j,'herda',typedef(x)))
for j in range(1,counts[9]+1):
    a=at(9,j);links_raw.add((0x02000000+u(a),'implementa',typedef(u(a+2))))
for j in range(1,counts[41]+1):
    a=at(41,j);links_raw.add((0x02000000+u(a),'aninhado_em',0x02000000+u(a+2)))
assert links_raw=={(int(x['origem'],16),x['relacao'],int(x['destino'],16)) for x in read('inventario/relacoes.csv') if x['relacao'] in ('herda','implementa','aninhado_em')}
for j in range(1,9):
    ty=typedef(u(at(20,j)+4))
    assert matrix[ty]['nome']==matrix[0x14000000+j]['tipo_ou_base']
print('Metadados',len(matrix))
# Subconjunto de instruções ECMA-335 presente nesta imagem. Rejeita códigos desconhecidos.
ops={}
def block(k,names):
    for i,name in enumerate(names.split()):
        if name!='_':ops[k+i]=name
block(0,'nop _ ldarg.0 ldarg.1 ldarg.2 ldarg.3 ldloc.0 ldloc.1 ldloc.2 ldloc.3 stloc.0 stloc.1 stloc.2 stloc.3 ldarg.s ldarga.s starg.s ldloc.s ldloca.s stloc.s ldnull ldc.i4.m1')
block(0x16,' '.join('ldc.i4.'+str(i) for i in range(9)))
block(0x1f,'ldc.i4.s ldc.i4 ldc.i8 ldc.r4 ldc.r8 _ dup pop _ call _ ret')
branches='br brfalse brtrue beq bge bgt ble blt bne.un bge.un bgt.un ble.un blt.un'
block(0x2b,' '.join(s+'.s' for s in branches.split()))
block(0x38,branches+' switch')
block(0x50,'ldind.ref stind.ref _ _ stind.i4 _ _ _ add sub mul div _ rem _ and or')
block(0x68,'conv.i2 conv.i4 conv.i8 _ conv.r8 _ conv.u8 callvirt')
block(0x72,'ldstr newobj castclass isinst')
block(0x7a,'throw ldfld ldflda stfld ldsfld _ stsfld')
block(0x8c,'box newarr ldlen ldelema _ ldelem.u1 _ _ ldelem.i4')
block(0x9a,'ldelem.ref _ stelem.i1 stelem.i2 stelem.i4 _ _ _ stelem.ref _ _ unbox.any')
block(0xd0,'ldtoken _ conv.u1')
block(0xdc,'endfinally leave leave.s _ conv.u')
block(0xfe01,'ceq cgt cgt.un _ _ ldftn')
block(0xfe13,'volatile. _ initobj constrained.')
def label(v):return f'IL_{v:04X}'
def decode(raw):
    i=0
    def take(fmt):
        nonlocal i
        v=struct.unpack_from('<'+fmt,raw,i)[0];i+=struct.calcsize('<'+fmt)
        return v
    while i<len(raw):
        off=i;op=take('B');a=''
        if op==254:op=0xfe00+take('B')
        if 14<=op<=19:a=str(take('B'))
        elif 31<=op<=35:a=str(take('biqfd'[op-31]))
        elif 43<=op<=68 or op in (221,222):
            delta=take('b' if op<=55 or op==222 else 'i');a=label(i+delta)
        elif op==69:
            ds=[take('i') for _ in range(take('I'))];a='('+', '.join(label(i+d) for d in ds)+')'
        elif op in {40,111,114,115,116,117,123,124,125,126,128,140,141,143,165,208,0xfe06,0xfe15,0xfe16}:
            token=take('I');a=f'0x{token:08X}'
            tab=token>>24;idx=token&0xffffff
            assert 0<idx<(lengths['#US'] if tab==112 else counts[tab]+1)
        yield off,ops[op],a
def loadindex(name):return {int(r['rid']):r for r in read(name+'.csv')}
refs=defaultdict(list)
for f in sorted(Path('cobertura_cil').glob('instrucoes_*.csv')):
    for x in read(f):refs[int(x['rid'])].append((int(x['IL'],16),x['opcode'],x['operando']))
cil=read('cil/matriz.csv');fn=loadindex('funcionalidades/metodos');reach=loadindex('alcance/metodos')
ehr=defaultdict(list)
for x in read('cil/excecoes.csv'):
    ehr[int(x['metodo'],16)&0xffffff].append(tuple(x[k] for k in ('tipo','try_inicio','try_limite','handler_inicio','handler_limite','token')))
summary=[];calls={};known={};seen=Counter()
for n in range(1,1422):
    rva=num(at(6,n));z=cil[n-1];body=b'';eh=[];header='sem RVA'
    assert int(z['metodo'],16)==0x06000000+n
    if rva:
        a=filepos(rva)
        if b[a]&3==2:header='tiny';size=b[a]>>2;code=a+1;more=False;stack=8;local=0
        else:
            assert b[a]&3==3
            header='fat';size=num(a+4);code=a+(u(a)>>12)*4;more=b[a]&8;stack=u(a+2);local=num(a+8)
        assert stack==int(z['maxstack']) and local==int(z['locais'] or '0',16)
        body=b[code:code+size];p=align(code+size)
        while more:
            flags=b[p];assert flags&63==1
            large=flags&64;more=flags&128
            end=p+num(p+1,3 if large else 1);p+=4
            while p<end:
                kind,ts,tl,hs,hl,arg=struct.unpack_from('<6I' if large else '<HHBHBI',b,p)
                eh.append(({0:'catch',2:'finally'}[kind],label(ts),label(ts+tl),label(hs),label(hs+hl),f'0x{arg:08X}' if kind==0 else ''))
                p+=24 if large else 12
            assert p==end
    assert eh==ehr[n],(n,eh,ehr[n])
    decoded=list(decode(body))
    if decoded!=refs[n]:
        print(n,next(((a,d) for a,d in zip(decoded,refs[n]) if a!=d),None));raise ValueError('CIL divergente')
    assert len(body)==int(z['bytes']) and len(decoded)==int(z['instrucoes'])==int(fn[n]['instrucoes'])==int(reach[n]['instrucoes'])
    for off,op,arg in decoded:
        seen[op]+=1;known[n,label(off)]=(op,arg)
        if op in ('call','callvirt') and 0x06000252<=int(arg,16)<=0x0600025d:calls[n,label(off)]=int(arg,16)&0xffffff
    summary.append([n,hex(rva),header,len(body),len(decoded),len(eh),sha(body) if body else '',z['classe'],reach[n]['classe']])
assert len(known)==76520 and len(calls)==725
assert calls=={(int(x['rid']),x['IL']):int(x['auxiliar']) for x in read('operacoes/locais.csv')}
print('Corpos',Counter(r[2] for r in summary),'opcodes',len(seen),'bytes',sum(r[3] for r in summary))
emit('metodos','rid RVA cabecalho bytes instrucoes clausulas SHA256_codigo classe alcance',summary)
for f,origin,dest,opcodes in [('chamadas','origem','destino',{'call','callvirt','newobj','ldftn'}),('acessos','metodo','campo',{'ldfld','ldflda','stfld','ldsfld','stsfld'})]:
    index={}
    for x in read('cil/'+f+'.csv'):
        assert int(x['quantidade'])==len(x['locais'].split())
        for il in x['locais'].split():
            k=(int(x[origin],16)&0xffffff,il)
            assert k not in index
            index[k]=(x['opcode'],x[dest])
    raw={k:v for k,v in known.items() if v[0] in opcodes}
    print(f,len(index),len(raw))
    assert index==raw,(set(raw.items())-set(index.items())).__iter__().__next__()
assert Counter(x['classe'] for x in read('cil/sem_corpo.csv'))=={'runtime':40,'PInvoke':6}
for x in read('cil/sem_corpo.csv'):
    a=at(6,int(x['metodo'],16)&0xffffff)
    assert not num(a) and (u(a+4)&3==3 if x['classe']=='runtime' else u(a+6)&8192)
for x in read('arquitetura/tipos.csv'):
    i=int(x['token'],16)&0xffffff
    for k,col in [(4,'campos'),(6,'metodos'),(20,'eventos'),(23,'propriedades')]:
        assert int(x[col])==sum(t==k and v==i for (t,j),v in owner.items())
events=read('interface/eventos.csv')
for x in events:
    n=int(x['rid'])
    assert known[n,x['IL_funcao']]==('ldftn',f"0x{0x06000000+int(x['handler']):08X}")
    assert known[n,x['IL_inscricao']][0] in ('call','callvirt')
assert len(events)==715
for x in read('inconsistencias/cil.csv'):
    assert known[int(x['rid']),x['IL']]==(x['opcode'],x['operando'])
edges=read('alcance/arestas.csv')
active={499}
while True:
    nxt=active|{int(e['destino']) for e in edges if e['habilitada']=='1' and int(e['origem']) in active}
    if nxt==active:break
    active=nxt
assert active=={n for n,x in reach.items() if x['caminho']}
for n,x in reach.items():
    assert fn[n]['caminho']==x['caminho'] and fn[n]['funcoes']
    if x['caminho']:assert x['caminho'].split()[0]=='499' and int(x['caminho'].split()[-1])==n
print('alcance',Counter(bool(reach[n]['caminho']) for n,i in known))
print('eventos',len(events))
# Manifesto imutável do commit anterior à fase. O índice raiz recebe uma nova seção.
manifest=read('encerramento/base.csv')
assert len(manifest)==len({r['arquivo'] for r in manifest})==591
links=0
for x in manifest:
    f=Path(x['arquivo']);data=f.read_bytes()
    if f==Path('README.md'):
        data=re.sub(rb'(?ms)^## \[Fase 11\.9 .*?(?=^## \[Fase 11\.8 )',b'',data)
        root=data.decode()
    assert len(data)==int(x['bytes']) and sha(data)==x['sha256'] and hashlib.sha1(b'blob %d\0'%len(data)+data).hexdigest()==x['git_blob'],f
    if f.suffix=='.csv':
        with f.open(encoding='utf8',newline='') as stream:
            rows=csv.reader(stream);w=len(next(rows))
            assert all(len(x)==w for x in rows),f
    if f.suffix=='.md':
        for path in re.findall(r'\]\(([^)]+)\)',data.decode()):
            if not path.startswith(('http','#')):
                assert (f.parent/path.split('#')[0]).exists(),(f,path)
                links+=1
print('Links locais',links)
phases=[]
for line in root.splitlines():
    match=re.match(r'^## \[?Fase ([\d.]+) — ([^\]]+)(?:\]\((.*?)\))?$',line)
    if not match:continue
    phase,title,doc=match.groups()
    folder=Path(doc).parent if doc else Path('inventario')
    base=[r['arquivo'] for r in manifest if Path(r['arquivo']).parent==folder]
    if doc:assert doc in base
    phases.append([phase,title,doc or 'README.md',str(folder),len(base),sum(s.endswith('.csv') for s in base)])
assert len(phases)==len({r[0] for r in phases})==41
emit('fases','fase titulo relatorio pasta arquivos_diretos csv_diretos',phases)
cat={x['id']:x for x in read('inconsistencias/catalogo.csv')}
grid=read('inconsistencias/builds.csv')
assert len(grid)==328 and {(r['id'],r['build']) for r in grid}=={(i,j) for i in cat for j in ('44497','48774','52395','52512')}
pending=[]
for r in grid:
    i=r['id'];a=cat[i];state=r['suporte']
    goal={'risco':'reproduzir condição e verificar efeito','limitação':'delimitar o alcance real','divergência':'medir consequência e persistência'}[a['natureza']]
    if state=='fora do ramo':goal='controle negativo'
    if i=='M08':goal='verificar ativação sem forçar rotina residual'
    if i=='S10' and state!='fora do ramo':goal='distinguir seletor isolado e carga ativa'
    pending.append([i,r['build'],a['gravidade'],a['natureza'],state,a['entidade'],a['antecedentes'],goal,a['teste_proposto'],a['RID_IL'],'não executado'])
emit('pendencias','id build gravidade natureza evidencia entidade antecedentes objetivo cenario RID_IL teste_dinamico',pending)
assert len(read('encerramento/regressao.csv'))==40 and all(r['retorno']=='0' for r in read('encerramento/regressao.csv'))
print('Integridade das fases verificada')
