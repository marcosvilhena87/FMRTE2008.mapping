"""Fase 11.6. Executar na raiz com fm.exe 52395, pasta original e pasta do leitor."""
import csv,hashlib,io,re,struct,sys
from collections import Counter,defaultdict
from pathlib import Path
from league import load,check_image
if not __debug__:raise RuntimeError('Não use -O')
def read(f):
    with open(f+'.csv',encoding='utf8',newline='') as fp:return list(csv.DictReader(fp))
def emit(name,header,rows):
    out=io.StringIO(newline='')
    w=csv.writer(out,lineterminator='\n')
    w.writerow(header.split());w.writerows(rows)
    data=out.getvalue().encode()
    p=Path('layouts',name+'.csv')
    if '--gerar' in sys.argv:p.write_bytes(data)
    assert p.read_bytes()==data,name
    print(name,len(rows))
args=[Path(s) for s in sys.argv[1:] if s!='--gerar']
fm,ref,reader=args
b=fm.read_bytes()
assert hashlib.sha256(b).hexdigest()=='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
m,c=load()
check_image(ref/'FMRTE.exe',reader,c,sorted(m))
def d(a):
    assert 0x400000<=a<=0x400000+len(b)-4,hex(a)
    return struct.unpack_from('<I',b,a-0x400000)[0]
def rtti(a):
    col=d(a-4)
    assert d(col)==0 and 0x401000<=d(a)<0x121a000
    i=d(col+12)+8-0x400000
    assert b[i:i+4]==b'.?AV'
    return b[i+4:b.index(b'\0',i)-2].decode(),d(col+4),col,d(col+16),d(a)
tables={};bases={}
for src in ['player/hibridos','coach','club','nation','league']:
    for x in read(src+'/tabelas'):
        a=int(x['tabela'],16)
        t=rtti(a)
        assert t==(x['classe'],int(x['delta']),*[int(x[k],16) for k in ('localizador','hierarquia','primeira_funcao')]),(x,t)
        tables[a]=t
    for x in read(src+'/heranca'):
        a=int(x['descritor'],16)
        assert [struct.unpack_from('<i',b,a-0x400000+i)[0] for i in (8,12,16)]==[int(x[k]) for k in ('mdisp','pdisp','vdisp')]
        i=d(a)+8-0x400000
        assert b[i+4:b.index(b'\0',i)-2].decode()==x['base']
        bases.setdefault(tuple(x.values()),set()).add(src)
emit('heranca','classe indice pai base mdisp pdisp vdisp inicio descritor fontes',[[*x,' '.join(sorted(y))] for x,y in sorted(bases.items())])
windows=[]
for src in ['club/consolidacao/nativo','league/nativo','nation/nativo','nation/consolidacao/nativo','coach/consolidacao/instrucoes_nativas']:
    for x in read(src):
        a=int(x['VA'],16)-0x400000;v=bytes.fromhex(x['bytes'])
        assert b[a:a+len(v)]==v
        windows.append([src,*x.values()])
emit('janelas','mapa VA bytes significado',windows)
cols=['v800','v801','v802a','v802b']; builds=['44497','48774','52395','52512']
fields={x['token']:x for x in read('estrutura/campos')}
lits=[];refs=defaultdict(list)
for n,v in sorted(c.items()):
    for i,o,a,s in v:
        if o.startswith('ldc.'):
            value=a or ('-1' if o.endswith('m1') else o.split('.')[-1])
            lits.append([n,i,o,value])
        if a in fields:refs[a].append(f'{n}/{i}/{o}')
for k in range(0,len(lits),4500):emit('numeros_'+str(k//4500+1),'rid IL opcode valor',lits[k:k+4500])
emit('metadados','token classe nome especie valor',[[t,fields[t]['classe'],fields[t]['nome'],x['especie'],x['valor']] for x in read('estrutura/constantes_layout') for t in [x['token']]])
offsets=read('memoria/offsets')
assert len(offsets)==320
matrix=[];markers=[]
for x in offsets:
    t=x['campo'];f=fields[t];vals=[x[k] for k in cols]
    matrix.append([t,x['nome'],f['tipo'],x['abertura'],*vals,f['leituras'],f['escritas'],f['enderecos'],' '.join(refs[t])])
    if int(vals[2] or 0)>100000:
        delta=16 if x['nome'].endswith(('PlayerBan','PlayerInjury')) else 0
        a=int(vals[2])-delta
        tables[a]=rtti(a)
        markers.append([t,x['nome'],*[hex(int(v)) for v in vals],hex(a),*tables[a][:2],delta])
emit('offsets','token campo tipo classe b44497 b48774 b52395 b52512 R W endereco locais',matrix)
emit('marcadores','token campo b44497 b48774 b52395 b52512 tabela52395 classe delta_objeto diferenca',markers)
emit('tabelas','VA classe delta localizador hierarquia primeira_funcao',[[hex(a),t[0],t[1],*map(hex,t[2:])] for a,t in sorted(tables.items())])
print('sem leitura',sum(x[8]=='0' for x in matrix),'dif802',sum(x[6]!=x[7] for x in matrix))
sel=[]
for x in read('memoria/seletores'):
    n=int(x['rid']);j=int(x['perfil']);v=x['valor_ou_referencia']
    a=int(v,16 if n in (1098,1099) else 10) if v else 0
    typ=''
    if j==2 and n in (996,1175,293,505):
        tables[a]=rtti(a);typ=tables[a][0]
    sel.append([builds[j],n,x['inicio'],x['ret'],x['chamadas_internas'],hex(a) if a>0 else v,typ])
emit('seletores','build rid inicio retorno chamadas VA_ou_retorno RTTI52395',sel)
comp=read('memoria/comparacao')
for x in comp:
    if x['campo']=='0x0400023A':
        a=int(x['v802a']);tables[a]=rtti(a)
emit('tabelas_complementares','VA classe delta localizador hierarquia primeira_funcao',[[hex(a),t[0],t[1],*map(hex,t[2:])] for a,t in sorted(tables.items()) if a in {int(z[5],16) for z in sel if z[6]}|{int(x['v802a']) for x in comp if x['campo']=='0x0400023A'}])
assert len(comp)==359
sites={(x['rid'],x['IL']):x for x in read('operacoes/locais')}
assert len(sites)==725
def access(s):return sites[tuple(s.split('/'))]
ops=[];groups=defaultdict(dict)
for n,bld in enumerate(builds):
    for x in read('operacoes/build_'+bld):
        k=x['rid'],x['IL'];z=sites[k]
        assert x['auxiliar']==z['auxiliar'] and x['bytes']==z['bytes']
        if n==0:ops.append([*k,z['sentido'],z['servico'],z['bytes']])
        row=ops[len(groups[bld])]
        assert row[:2]==list(k)
        value=x['enderecos'] or x['estado']
        row.append(value);groups[bld][k]=value
assert len(ops)==725 and all(len(r)==9 for r in ops)
emit('compatibilidade','rid IL modo servico bytes b44497 b48774 b52395 b52512',ops)
print('variantes',sum(len(set(x[5:]))>1 for x in ops))
def context(x):
    g=x['dominio'].split('/')[0]
    if g=='Coach':return {'0':'técnico','1':'híbrido','2':'humano'}[x['perfil']]
    return x['perfil'] or g
allrows=defaultdict(dict)
for x in read('operacoes/pares'):
    p=context(x)
    for side,loc in [('R','leitura'),('W','escrita')]:
        k=x[loc]
        if not k:continue
        z=access(k)
        assert z['sentido']==side and z['bytes']==x['bytes']
        chain=x['cadeia_'+side]
        base,off=re.fullmatch(r'(.+)([+-]\d+)',chain).groups()
        start=int(off);size=int(z['bytes'])
        ident=(k,chain)
        allrows[x['build'],p,base][ident]=[k,side,z['campo'],z['nome'] or x['campo'],z['servico'],start,start+size,size,start%size]
over=[];intervals=[]
for (build,p,base),group in sorted(allrows.items()):
    rows=sorted(group.values(),key=lambda v:v[5])
    for i,r in enumerate(rows):
        intervals.append([build,p,base,*r])
        for s in rows[i+1:]:
            if s[5]>=r[6]:break
            if r[2] and r[2]==s[2] and r[5:7]==s[5:7]:continue
            over.append([build,p,base,r[0],r[3],s[0],s[3],s[5],min(r[6],s[6]),'igual' if r[5:7]==s[5:7] else 'parcial'])
emit('intervalos','build perfil base local modo token campo servico inicio limite bytes resto',intervals)
emit('sobreposicoes','build perfil base local1 campo1 local2 campo2 inicio limite extensao',over)
print('restos',Counter(r[-1] for r in intervals),'interseções',Counter(r[-1] for r in over))
assert len({x[3] for x in intervals if x[4]=='W'})==262
# Normalizar PERSON e NON_PLAYER somente onde a imagem foi conferida.
for x in read('coach/consolidacao/nativo'):
    a=int(x['vtable_Q'],16)
    for suffix in ('R','W'):
        assert d(a+4*int(x['slot_'+suffix]))==int(x['funcao_'+suffix],16)
    assert int(x['editor_P'])-int(x['nativo_P'])==(8 if x['tipo']=='1' else 0)
assert d(0x15ea338+4)+4==292 and d(0x15ea338+8)+4==328
common={};hybrid=defaultdict(list)
for build,p,base,k,side,t,name,svc,start,end,sz,rest in intervals:
    if build=='52395' and base=='P' and t:
        if p=='comum':common[t,side]=(name,k,start,sz)
        if p=='híbrido':hybrid[t,side].append((name,k,start,sz))
normalized=[]
for t,side in sorted(common.keys() & hybrid.keys()):
    name,k,a,sz=common[t,side]
    for _,h,y,size in hybrid[t,side]:
        assert size==sz
        normalized.append([t,name,side,sz,k,a,h,y,y+292,a-236,'PLAYER' if a==y+292 else 'PERSON' if a-236==y else 'outro'])
emit('bases52395','token campo modo bytes comum delta_O_comum hibrido delta_P delta_O_hibrido delta_PERSON_comum equivalencia',normalized)
print(Counter(r[-1] for r in normalized))
assert len(lits)==9853 and len(windows)==192 and len(tables)==122
assert Counter(r[3] for r in matrix)=={'comum':304,'variável':13,'somente alternativo':2,'sem atribuição':1}
assert all(int(r[7])-int(r[6])==16 for r in matrix if r[6]!=r[7])
assert all(r[6]=='prefMoves' for r in intervals if r[-1])
assert len(over)==148 and all(x[-1]=='igual' for x in over)
assert Counter(r[-1] for r in normalized)=={'PLAYER':28,'PERSON':17,'outro':5}
# Preservar também os campos sem gravação, resolutores e leituras sem perfil de entidade.
seen={x[3] for x in intervals}
aux=[r for r in ops if r[0]+'/'+r[1] not in seen]
assert len(aux)==169 and all(r[2]=='R' for r in aux)
emit('auxiliares','rid IL modo servico bytes b44497 b48774 b52395 b52512',aux)
shared=defaultdict(set)
for build,p,base,k,side,t,name,svc,start,end,sz,rest in intervals:
    shared[build,p,base,start,end,t,name].add(k)
aliases=[[*key,' '.join(sorted(val))] for key,val in sorted(shared.items()) if len(val)>2]
emit('multiplos','build perfil base inicio limite token campo locais',aliases)
