"""Fase 11.3. Auditoria da pilha, proveniência imediata e fluxos intraprocedurais."""
from collections import Counter,defaultdict,deque
from pathlib import Path
from tempfile import TemporaryDirectory
import csv,io,sys,re,subprocess,shutil
from league import load,token
if not __debug__:raise RuntimeError('Execute sem -O')
root=Path('cobertura_cil')
gen='--gerar' in sys.argv
args=[x for x in sys.argv[1:] if x!='--gerar']
if args:
    image,lib=Path(args[0]).resolve()/'FMRTE.exe',Path(args[1]).resolve()
    with TemporaryDirectory() as tmp:
        shutil.copytree('inventario',Path(tmp)/'inventario')
        subprocess.run([sys.executable,Path('tools/mapa_cil.py').resolve(),image,lib],cwd=tmp,check=True)
        paths=sorted(f.relative_to(tmp) for f in (Path(tmp)/'cil').rglob('*') if f.is_file())
        for f in paths:assert f.read_bytes()==(Path(tmp)/f).read_bytes(),f
        print('Reextração',len(paths))
    sys.path.insert(0,str(lib))
    from tools.cil import CILReader
    reader=CILReader.from_file(image)
def read(p):
    with open(p+'.csv',encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def emit(name,header,rows):
    out=io.StringIO(newline='')
    w=csv.writer(out,lineterminator='\n')
    w.writerow(header.split())
    w.writerows(rows)
    path=root/(name+'.csv')
    if gen:path.write_bytes(out.getvalue().encode())
    assert path.read_bytes()==out.getvalue().encode(),path
def index(p,key='token'):return {r[key]:r for r in read(p)}
def grouped(p,key='metodo'):
    d=defaultdict(list)
    for x in read('cil/'+p):d[x[key]].append(x)
    return d
m,c=load()
tok=index('cil/tokens')
meta=index('inventario/metodos')
types=index('arquitetura/tipos')
ops=index('cil/opcodes','opcode')
blocks=grouped('blocos')
eh=grouped('excecoes')
leaves=grouped('saidas')
def parts(text):
    depth=0
    total=int(bool(text))
    for ch in text:
        if ch in '<[(':depth+=1
        if ch in '>])':depth-=1
        if ch==',' and depth==0:total+=1
    assert depth==0
    return total
def signature(k):
    r=tok.get(k) or meta[k]
    s=r['assinatura']
    assert s.endswith(')'),s
    start,body=s.split('(',1)
    count=parts(body[:-1])
    instance=int(start.startswith('instance '))
    value=int('void' not in start.split())
    if args:
        x=reader.tables.resolve_token(int(r['pai'] if k.startswith('0x2B') else k,16))
        sig=reader.signatures.read(x)
        assert (count,instance,value)==(len(sig.parameters),int(bool(sig.flags&32)),int(sig.type_name!='void')),k
    return count,instance,value
sigs={k:signature(k) for k in set(meta)|{a for v in c.values() for i,o,a,s in v if o in ('call','callvirt','newobj','ldftn')}}
def rule(o,a,k):
    if o in ('call','callvirt','newobj'):
        cnt,self_,res=sigs[a]
        if o=='newobj':
            assert self_ and not res
            return cnt,1,'construção'
        if o=='callvirt':assert self_
        return cnt+self_,res,'chamada' if o=='call' else 'callvirt'
    if o=='ret':return sigs[k][2],0,'retorno'
    if o.startswith('ldarg'):return 0,1,'end.arg' if 'arga' in o else 'argumento'
    if o.startswith('ldloc'):return 0,1,'end.local' if 'loca' in o else 'local'
    if o.startswith('stloc'):return 1,0,'grava.local'
    if o.startswith('starg'):return 1,0,'grava.arg'
    if o.startswith('ldc.') or o in ('ldstr','ldnull'):return 0,1,'constante'
    if o in ('ldftn','ldtoken'):return 0,1,'função' if o=='ldftn' else 'metadado'
    if o in ('ldfld','ldsfld','ldflda'):return int(o!='ldsfld'),1,'end.campo' if o=='ldflda' else 'campo'
    if o in ('stfld','stsfld'):return 1+int(o=='stfld'),0,'grava.campo'
    if o.startswith('ldelem'):return 2,1,'end.item' if o=='ldelema' else 'item'
    if o.startswith('stelem'):return 3,0,'grava.item'
    if o.startswith('stind'):return 2,0,'grava.indireta'
    if o=='ldind.ref':return 1,1,'indireta'
    if o=='initobj':return 1,0,'inicializa'
    if o=='newarr':return 1,1,'aloca.vetor'
    if o=='ldlen':return 1,1,'tamanho'
    if o.startswith('conv.'):return 1,1,'converte'
    if o in ('box','castclass','unbox.any','isinst'):return 1,1,'tipo'
    if o in ('add','mul','sub','div','rem'):return 2,1,'aritmética'
    if o in ('and','or'):return 2,1,'bits'
    if o in ('ceq','cgt','cgt.un'):return 2,1,'compara'
    if o=='dup':return 1,2,'duplica'
    if o=='pop':return 1,0,'descarta'
    if o=='throw':return 1,0,'exceção'
    if o in ('constrained.','volatile.'):return 0,0,'prefixo'
    if o.startswith('leave'):return 0,0,'saída'
    if o=='endfinally':return 0,0,'continuação'
    if o in ('br','br.s'):return 0,0,'salto'
    if o=='switch':return 1,0,'seleção'
    assert ops[o]['operando'] in ('short','long'),o
    return (1 if o.startswith(('brtrue','brfalse')) else 2),0,'condição'
def dispatch(o,a,s):
    if o=='ldftn':return 'ponteiro'
    if o=='newobj':return 'construtor'
    if s.endswith('::Invoke'):return 'delegado' if a in meta else 'Control.Invoke'
    if o=='call':return 'direta'
    if a in meta:
        flags=int(meta[a]['flags'],16)
        return 'virtual' if flags&64 and not flags&32 else 'alvo fixo'
    return 'callvirt externo'
def short(i):return i.removeprefix('IL_')

stats=Counter();usage=Counter();dispatches=Counter()
results=[];regions=[];dead=[];cfg=[];calls=[];matrix=[];effects=[]
allops=Counter()
for n,v in sorted(c.items()):
    k=token(n)
    b=blocks[k]
    clauses=eh[k]
    assert len(b)==int(m[n]['blocos'])
    loc=m[n]['locais']
    locals_n=parts(tok[loc]['assinatura']) if loc else 0
    if args and loc:assert len(reader.signatures.read(reader.tables.resolve_token(int(loc,16))).parameters)==locals_n
    args_n=sum(sigs[k][:2])
    ix={i:j for j,(i,o,a,s) in enumerate(v)}
    assert len(ix)==len(v) and v[0][0]=='IL_0000'
    ix[b[-1]['limite']]=len(v)
    assert int(short(b[-1]['limite']),16)==int(m[n]['bytes'])
    starts={x['inicio'] for x in b}
    routes={r['leave']:r['finally'].split()+[r['destino']] for r in leaves[k]}
    resumes=defaultdict(set)
    for site,path in routes.items():
        final=sorted([x for x in clauses if x['tipo']=='finally' and x['try_inicio']<=site<x['try_limite'] and not x['try_inicio']<=path[-1]<x['try_limite']],key=lambda x:ix[x['try_limite']]-ix[x['try_inicio']])
        assert [x['handler_inicio'] for x in final]==path[:-1]
        for u,w in zip(path,path[1:]):resumes[u].add(w)
    flow={};owner={};protected={};ends={};rules={};counts=Counter()
    for x in b:
        u=x['inicio'];lim=x['limite']
        section=v[ix[u]:ix[lim]]
        i,o,a,s=section[-1]
        assert (i,o)==(x['ultima'],x['opcode'])
        ends[i]=u
        active=[z for z in clauses if z['try_inicio']<=u<z['try_limite']]
        protected[u]=active
        assert [z['ordem'] for z in active]==x['clausulas_try'].split()
        for j,row in enumerate(section):
            at,op,arg,sym=row
            owner[at]=u
            if j:flow[section[j-1][0]]=[at]
            rules[at]=rule(op,arg,k)
            allops[op]+=1
            fmt=ops[op]['operando']
            if fmt in ('M','F','A','T','U'):
                assert tok[arg]['nome']==sym,(n,row)
                usage[arg]+=1
            if op.startswith(('ldloc','stloc','ldarg','starg')):
                slot=int(arg or op.split('.')[-1])
                assert 0<=slot<(locals_n if 'loc' in op else args_n),(n,row)
            if op in ('constrained.','volatile.'):
                assert j+1<len(section) and section[j+1][1] in (('callvirt',) if op=='constrained.' else ('ldsfld','stsfld','ldfld','stfld'))
        dest=[]
        if o.startswith('leave'):
            assert a==routes[i][-1]
            dest=routes[i][:1]
        elif o=='endfinally':
            h,=[z['handler_inicio'] for z in clauses if z['tipo']=='finally' and z['handler_inicio']<=i<z['handler_limite']]
            dest=sorted(resumes[h])
        elif o not in ('ret','throw'):
            if o=='switch':dest=re.findall('IL_[0-9A-F]+',a)
            if ops[o]['operando'] in ('short','long'):dest=[a]
            if o not in ('br','br.s'):dest.append(lim)
        assert dest==x['sucessores'].split() and set(dest)<=starts,(n,i,dest)
        flow[i]=dest
    assert set(flow)==set(owner)==set(ix)-{b[-1]['limite']}
    # Contexto separado para cada continuação de leave e para desenrolamento excepcional.
    q=deque();states={};incoming={};peak=0;merges=set()
    def merge(old,new):
        if old is None:return new
        assert len(old)==len(new),(n,old,new)
        return tuple(x|y for x,y in zip(old,new))
    def push(at,ctx,stack):
        key=(at,ctx)
        val=merge(states.get(key),stack)
        if states.get(key)!=val:
            states[key]=val
            q.append(key)
    push('IL_0000',(),())
    while q:
        at,ctx=q.popleft()
        st=states[at,ctx]
        incoming[at]=merge(incoming.get(at),st)
        if at in starts:
            for z in protected[at]:
                h=z['handler_inicio']
                if z['tipo']=='catch':push(h,(),(frozenset(['EX'+z['ordem']]),))
                else:push(h,('exception',),())
        _,op,a,s=v[ix[at]]
        take,give,cat=rules[at]
        assert len(st)>=take,(n,at,st,op)
        post=st[:len(st)-take]+(frozenset([short(at)]),)*give
        peak=max(peak,len(st),len(post))
        if op.startswith('leave'):
            path=routes[at]
            push(path[0],tuple(path[1:]),())
        elif op=='endfinally':
            assert ctx and not post
            if ctx[0]!='exception':
                assert ctx[0] in flow[at]
                push(ctx[0],ctx[1:],())
        else:
            if op=='ret':assert not post
            for dst in flow[at]:push(dst,ctx,post)
    assert peak<=int(m[n]['maxstack']),(n,peak,m[n]['maxstack'])
    for z in clauses:
        h=z['handler_inicio']
        regions.append([n,z['ordem'],z['tipo'],z['try_inicio'],z['try_limite'],h,z['handler_limite'],z['excecao'],len(incoming[h]) if h in incoming else '-',sum(z in a for a in protected.values()),' '.join(sorted(resumes[h]))])
    for x in b:
        u=x['inicio'];i=x['ultima']
        exc=[z['handler_inicio'] for z in protected[u]]
        cfg.append([n,u,i,x['sucessores'],' '.join(exc),len(incoming[u]) if u in incoming else '-',len(incoming[i])-rules[i][0]+rules[i][1] if i in incoming else '-'])
    for at,op,a,s in v:
        take,give,cat=rules[at]
        st=incoming.get(at)
        if st is None:
            dead.append([n,at,op,a,owner[at]])
            before=after='-';sources=''
        else:
            before=len(st)
            after=0 if op.startswith('leave') or op=='throw' else before-take+give
            sources=' '.join('|'.join(sorted(z)) for z in st[before-take:])
            if any(len(z)>1 for z in st):merges.add(at)
        if op in ('call','callvirt','newobj','ldftn'):
            mode=dispatch(op,a,s)
            dispatches[mode]+=1
            calls.append([n,short(at),op,a,mode,sources])
        counts[cat]+=1
        stats[cat]+=1
        matrix.append([n,short(at),op,a,cat,short(owner[at]),before,take,give,after,sources])
    results.append([n,k,m[n]['nome'],len(v),len(b),len(clauses),args_n,locals_n,peak,m[n]['maxstack'],len(v)-len(incoming),len(merges)])
    effects.append([n,counts['grava.campo'],counts['grava.item'],counts['grava.indireta'],counts['inicializa'],counts['grava.arg'],counts['grava.local'],counts['construção'],counts['chamada'],counts['callvirt'],counts['função'],counts['exceção']])
assert allops=={op:int(x['ocorrencias']) for op,x in ops.items()}
assert usage==Counter({a:int(x['usos_IL']) for a,x in tok.items()})
print(len(results),len(matrix),len(cfg),len(regions),len(dead),len(calls),dispatches)
# Resolução conservadora de slots no conjunto fechado dos tipos publicados.
parents={x['origem']:x['destino'] for x in read('inventario/relacoes') if x['relacao']=='herda'}
def inherits(child,parent):
    while child in types:
        if child==parent:return True
        child=parents.get(child)
    return False
def overrides(k):
    base=meta[k]
    return [j for j,r in meta.items() if r['nome']==base['nome'] and r['blob']==base['blob']
            and int(r['flags'],16)&0x140==0x40 and inherits(r['titular'],base['titular'])]
delegates=[];targets=defaultdict(set)
for n,v in sorted(c.items()):
    for p,(at,op,a,s) in enumerate(v):
        if op!='ldftn':continue
        i2,o2,b,s2=v[p+1];i3,o3,d,s3=v[p+2]
        assert o2=='newobj' and s2.endswith('::.ctor')
        kind='evento' if '::add_' in s3 else 'thread' if s3=='System.Threading.Thread::.ctor' else 'local'
        delegates.append([n,at,a,s,i2,s2,i3,kind,s3 or o3])
        targets[s2.split('::')[0]].add(a)
virtual=[]
for n,i,op,a,mode,source in calls:
    if mode not in ('virtual','delegado','Control.Invoke'):continue
    s=tok[a]['nome']
    options=sorted(targets[s.split('::')[0]]) if mode=='delegado' else overrides(a) if mode=='virtual' else [token(136)]
    virtual.append([n,i,mode,a,s,source,' '.join(options)])
assert (len(results),len(matrix),len(cfg),len(regions),len(dead),len(calls))==(1375,76520,4130,54,0,20678)
assert len(virtual)==73 and len(delegates)==738
assert Counter((token(n),o,a,'IL_'+i) for n,i,o,a,_,_ in calls)==Counter((x['origem'],x['opcode'],x['destino'],i) for x in read('cil/chamadas') for i in x['locais'].split())
assert sum(len(x['sucessores'].split())>1 for v in blocks.values() for x in v)>0
emit('metodos','rid token metodo instrucoes blocos clausulas argumentos_com_this locais pico maxstack sem_caminho origens_alternativas',results)
emit('blocos','rid inicio fim_inclusivo sucessores handlers_possiveis entrada saida',cfg)
emit('excecoes','rid ordem tipo try_inicio try_limite handler_inicio handler_limite excecao pilha blocos_try retomadas_normais',regions)
emit('delegados','rid IL_funcao token destino IL_construtor delegado IL_uso classe uso',delegates)
emit('despacho','rid IL classe token declarado fontes candidatos_por_tipo',virtual)
emit('efeitos','rid stfld_stsfld stelem stind initobj starg stloc newobj call callvirt ldftn throw',effects)
emit('sem_caminho','rid IL opcode operando bloco',dead)
emit('semantica','classe total',sorted(stats.items()))
emit('opcodes','opcode formato quantidade classe retira produz',[[op,x['operando'],allops[op],cat,pop,give] for op,x in sorted(ops.items()) for pop,give,cat in [rule(op,'0x06000003',token(3)) if op not in ('call','callvirt','newobj','ret') else ('assinatura','assinatura',{'call':'chamada','callvirt':'callvirt','newobj':'construção','ret':'retorno'}[op])]])
for group,rows,header,limit in [('chamadas',calls,'rid IL opcode alvo classe fontes',9000),('instrucoes',matrix,'rid IL opcode operando classe bloco entrada retira produz saida fontes',9000)]:
    ranges=[]
    for pos in range(0,len(rows),limit):
        part=rows[pos:pos+limit]
        name=group+'_'+str(1+pos//limit).zfill(2)
        emit(name,header,part)
        ranges.append([name+'.csv',len(part),*part[0][:2],*part[-1][:2]])
    emit('indice_'+group,'arquivo linhas rid_inicio IL_inicio rid_fim IL_fim',ranges)
# A procedência é da pilha, sem presumir equivalência após armazenamento em local.
def rid2(k):return int(k[4:],16)
origins={(n,i):(op,a) for n,i,op,a,*_ in matrix}
discard=[];write_uses=[];consumed=defaultdict(list)
for n,i,op,a,cat,u,b,p,g,e,src in matrix:
    for j in src.replace('|',' ').split():
        if not j.startswith('EX'):consumed[n,j].append((i,op))
    if op=='pop':
        for j in src.split('|'):
            code,arg=origins.get((n,j),('catch',''))
            discard.append([n,i,j,code,arg,tok[arg]['nome'] if arg in tok else ''])
for n,i,op,a,mode,src in calls:
    if a in {token(t) for t in range(602,606)}:
        write_uses.append([n,i,a,tok[a]['nome'],src,' '.join(x+'/'+o for x,o in consumed[n,i])])
emit('descartes','rid IL_pop fonte opcode operando simbolo',discard)
emit('gravacoes','rid IL alvo nome fontes consumidores_retorno',write_uses)
# Fecho por chamadas internas, com alternativas virtuais e delegados tipados.
possible={(n,i):opt.split() for n,i,mode,a,s,src,opt in virtual}
edges=defaultdict(set);fx=defaultdict(set)
for n,i,op,a,cat,*_ in matrix:
    if op in ('stfld','stsfld'):fx[n].add('campo')
    if op.startswith(('stelem','stind')) or op=='initobj':fx[n].add('memória local ou referenciada')
    if op=='throw':fx[n].add('throw')
    if op in ('call','callvirt','newobj'):
        if a in meta:
            t=rid2(a)
            edges[n].add(t)
            if m[t]['classe']=='PInvoke':fx[n].add(meta[a]['nome'])
        else:fx[n].add('biblioteca')
        if (n,i) in possible:
            edges[n].update(rid2(z) for z in possible[n,i])
            if not possible[n,i]:fx[n].add('delegado sem alvo interno')
base={n:set(fx[n]) for n in c}
again=True
while again:
    again=False
    for n in c:
        old=len(fx[n])
        for target in edges[n]:fx[n].update(fx[target])
        again|=old!=len(fx[n])
emit('propagacao','rid efeitos_locais destinos_internos efeitos_possiveis',[[n,' | '.join(sorted(base[n])),' '.join(map(str,sorted(edges[n]))),' | '.join(sorted(fx[n]))] for n in sorted(c)])
assert all(int(x[8])<=int(x[9]) for x in results)
assert len(write_uses)==262 and len(discard)==926
print('Retornos',Counter(x[-1].split('/')[-1] for x in write_uses))
print('Descartes',Counter(x[3] for x in discard))
print('Efeitos',Counter(y for n in c for y in fx[n]))
assert all(x[-1].endswith('/pop') and ' ' not in x[-1] for x in write_uses)
assert Counter(x[2] for x in write_uses)=={token(602):3,token(603):33,token(604):51,token(605):175}
assert {(x[0],x[1]) for x in discard if x[4]==token(1418)}=={(1412,'0014'),(1413,'0012')}
assert {(r[0],r[1]) for r in matrix if '|' in r[-1]}=={(110,'0BF8'),(1161,'00D2')}
assert len([r for r in virtual if not r[-1]])==13
assert all('IrregularMemoryScan+' in r[4] for r in virtual if not r[-1])
assert len(stats)==38 and sum(len(set(x[3].split())) for x in cfg)==3759
print('Fase 11.3 OK')
