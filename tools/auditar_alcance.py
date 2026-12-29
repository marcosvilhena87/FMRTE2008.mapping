"""Fase 11.4. Fecho monotônico com pré-requisitos para ativações indiretas."""
import csv,sys,io
from collections import Counter,defaultdict,deque
from pathlib import Path
from league import load,token,check_image
if not __debug__:raise RuntimeError('Execute sem -O')
def read(p):
    with open(p+'.csv',encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def rid(t):return int(t[4:],16)
def emit(p,head,rows):
    b=io.StringIO(newline='')
    w=csv.writer(b,lineterminator='\n')
    w.writerow(head.split());w.writerows(rows)
    path=Path('alcance',p+'.csv')
    if '--gerar' in sys.argv:path.write_bytes(b.getvalue().encode())
    assert path.read_bytes()==b.getvalue().encode(),p
    print(p,len(rows))
m,c=load()
args=[x for x in sys.argv[1:] if x!='--gerar']
if args:
    check_image(Path(args[0])/'FMRTE.exe',args[1],c,sorted(m))
    from xml.etree import ElementTree
    for filename,tag in [('config.xml','Config'),('Languages/english.xml','Language'),('Languages/portugues.xml','Language')]:
        xml=ElementTree.parse(Path(args[0])/filename).getroot()
        assert xml.tag==tag and xml.get('className')=='FM_Editor.'+tag
        assert not any('MemoryFreeze' in el.get('className','') or 'IrregularMemoryScan' in el.get('className','') for el in xml.iter())
        if tag=='Language':assert xml.find('Strings').get('className')=='System.Collections.SortedList' and xml.find('Name') is not None
def name(n):return m[n]['nome']
def typ(n):return name(n).split('::')[0]
def method(n):return name(n).split('::')[1]
meta={rid(x['token']):x for x in read('inventario/metodos')}
types={x['token']:x for x in read('arquitetura/tipos')}
fields={x['token']:x for x in read('inventario/campos')}
props={(types[x['titular']]['nome'].split('.')[-1],x['nome']):{role:rid(z) for role,z in (a.split('=') for a in x['acessores'].split())} for x in read('inventario/propriedades')}
pages=read('interface/paginas')
slots={(int(x['rid']),'IL_'+x['IL']):x for x in read('cobertura_cil/despacho')}
ctors={m[n]['titular']:n for n in m if method(n)=='.cctor'}
dispose={typ(n):n for n in m if method(n)=='Dispose' and n!=743}
assert len(ctors)==13 and len(dispose)==21
edges=set();external=[];reflections=[];refs=defaultdict(list);binds=[];sub=[];dispatch=[]
def link(n,t,i,kind,level=0,req=(),detail=''):
    assert n in m and t in m
    edges.add((n,t,i,kind,level,tuple(sorted(set(req))),detail))
def loc(n,suffix):
    return [i for i,o,a,s in c[n] if s.endswith('::'+suffix)]
for n,v in c.items():
    for j,(i,o,a,s) in enumerate(v):
        if a.startswith('0x06'):refs[rid(a)].append((n,i,o))
        if o in ('ldsfld','stsfld') and a in fields:
            t=ctors.get(fields[a]['titular'])
            if t and t!=n:link(n,t,i,'CLR.cctor',1,(),s)
        if o not in ('newobj','callvirt','call'):continue
        if not a.startswith('0x06'):
            if a!='0x0A0001C0':external.append([n,i,o,a,s])
            if 'System.Reflection.' in s or 'System.Type::' in s or 'Activator::' in s:
                reflections.append([n,i,s])
            if a=='0x0A0001C0':
                assert n in (240,399) and o=='newobj'
                link(n,1103,i,'MemberRef')
                link(n,1102,loc(n,'Sort')[0],'IComparer',2,(1103,),'string,int32')
            continue
        t=rid(a)
        if o=='newobj' and typ(t) in dispose:
            link(n,dispose[typ(t)],i,'ciclo.Dispose',2,(t,),typ(t))
        x=slots.get((n,i))
        if not x or x['classe']=='delegado':
            link(n,t,i,o if not x else 'Invoke')
            continue
        assert x['classe']=='virtual'
        candidates=[rid(z) for z in x['candidatos_por_tipo'].split()]
        if t==4:
            valid={int(p['load']) for p in pages if int(p['auxiliar'])==n}
        elif t==5:
            valid={557} if n==1152 else {int(p['save']) for p in pages}
        elif t==7:
            valid={u for u in candidates if typ(u)==typ(n)} or {7}
        else:
            assert t in (356,357)
            loan=(n==361 or (n,i) in {(747,'IL_0171'),(749,'IL_00BC'),(281,'IL_03F3')})
            valid={t+7 if loan else t}
        assert valid and valid<={t,*candidates}
        for u in sorted(valid):
            guards=()
            if t==5:
                guards=(1154,) if n==1152 else (() if u==5 else (next(int(p['auxiliar']) for p in pages if int(p['save'])==u),))
            if t in (356,357) and u!=t:guards=(362,) if n!=361 else ()
            link(n,u,i,'virtual',1,guards,str(t))
            dispatch.append([n,i,t,u,name(u)])
for x in read('cobertura_cil/delegados'):
    n=int(x['rid']);t=rid(x['token']);i=x['IL_uso'];use=x['uso']
    guard=()
    if x['classe']=='thread':
        assert loc(n,'Start')
        kind='Thread.Start';i=loc(n,'Start')[-1]
    elif x['classe']=='local':
        assert n==t==136
        kind='Control.Invoke';i=loc(n,'Invoke')[0]
    elif n==1388:
        kind='Timer.Elapsed';guard=(1392,)
    elif n==95:
        assert len(loc(n,'RunWorkerAsync'))==3
        kind='BackgroundWorker'
    elif n in (586,588,589,590,591,132):
        kind='evento.interno'
        dt=x['delegado'].split('::')[0]
        inv,=[r for r in m if typ(r)==dt and method(r)=='Invoke']
        guard=(inv,)
    else:
        kind='WinForms'
    link(n,t,i,kind,1,guard,use)
    sub.append([n,i,t,kind,' '.join(map(str,guard)),use])
sources={'Attributes':'PlayerAttributes','currentS.Attributes':'CoachAttributes','Positions':'Positions','currentS':'Coach','currentP.Information':'PlayerInfo','currentC':'Club','currentS.Personality':'Personality','currentP.Personality':'Personality','currentC.Stadium':'Stadium','currentN.Stadium':'Stadium','currentN.Information':'NationInformation','currentC.Finances':'ClubFinances'}
def binding(n,i,ty,key,mode,write=True):
    pair=props.get((ty,key),{})
    binds.append([n,i,ty,key,mode,pair.get('get',''),pair.get('set','') if write else ''])
    for k,t in pair.items():
        if k=='get' or write:link(n,t,i,mode+'.'+k,2,(),ty+'.'+key)
for x in read('interface/bindings'):
    binding(int(x['rid']),x['IL'],sources[x['origem']],x['membro'],'binding')
grade={x['IL231']:x for x in read('league/grade')}
for n in (231,283):
    for j,(i,o,a,s) in enumerate(c[n]):
        if s.endswith(('::set_DataPropertyName','::set_DisplayMember','::set_ValueMember')):
            binding(n,i,'Standing' if n==231 else 'Common+ValuePair',c[n][j-1][3].strip("'"),'grade' if n==231 else 'combo',n==231 and grade[i]['visivel']=='1' and grade[i]['somente_leitura']=='0')
for (ty,key),pair in props.items():
    if ty not in ('Language','Config'):continue
    for role,t in pair.items():
        readxml=636 if ty=='Language' else 651
        if role=='get':
            link(459,t,'IL_003E','XML.get',3,(readxml+1,),ty+'.'+key)
        else:
            if key!='Strings':
                link(readxml,t,'IL_0009','XML.set',3,(448,) if key=='Currency' else (448,476),ty+'.'+key)
    link(472,pair['get'],'IL_0027','XML.valor',3,(readxml,),ty+'.'+key)
# O delegado Progress é passado a Control.Invoke. O stub Invoke é somente candidato CLR.
link(136,180,'IL_0027','CLR.delegado',2,(179,),'Progress.Invoke')
edges=sorted(edges)
def solve(level,root=499):
    reached={root:None}
    changed=True
    while changed:
        changed=False
        updates={}
        for e in edges:
            n,t,i,kind,l,req,d=e
            if l<=level and n in reached and t not in reached and all(q in reached for q in req):
                updates.setdefault(t,e)
        if updates:reached.update(updates);changed=True
    return reached
stages=[solve(z) for z in range(4)]
live=stages[-1]
print('estágios',list(map(len,stages)),len(edges),len(external),len(binds),[x[:4] for x in binds if not x[5]][:15])
def enabled(e,seen):
    return e[0] in seen and all(q in seen for q in e[5])
def replay(level):
    # Algoritmo independente por agenda de dependências satisfeitas.
    waiting=defaultdict(list);need={}
    for e in edges:
        if e[4]<=level:
            need[e]={e[0],*e[5]}
            for q in need[e]:waiting[q].append(e)
    seen=set();todo=deque([499])
    while todo:
        n=todo.popleft()
        if n in seen:continue
        seen.add(n)
        for e in waiting[n]:
            need[e].discard(n)
            if not need[e]:todo.append(e[1])
    return seen
for level,d in enumerate(stages):
    assert replay(level)==set(d)
    assert all(t in d for e in edges if e[4]<=level and enabled(e,d) for t in [e[1]])
def stage(n):return next((z for z,d in enumerate(stages) if n in d),4)
def path(n):
    if n not in live:return ''
    level=stage(n)
    chain=[n]
    while chain[-1]!=499:
        e=stages[level][chain[-1]]
        assert enabled(e,stages[level]) and e[0] not in chain
        chain.append(e[0])
    return ' '.join(map(str,reversed(chain)))
incoming=defaultdict(set);adj=defaultdict(set)
for n,t,i,kind,l,req,d in edges:
    assert any(j==i for j,*_ in c[n])
    incoming[t].add(n)
    adj[n].add(t)
def closure(n):
    q=[n];seen=set()
    while q:
        for t in adj[q.pop()]:
            if t not in seen:seen.add(t);q.append(t)
    return seen
forward={n:closure(n) for n in m}
cycles={n:sorted(t for t in forward[n] if n in forward[t]) for n in m}
def status(n):
    if n in live:return ['explícito','ativação','integração','reflexão'][stage(n)]
    if n==4:return 'slot substituído'
    if n==634:return 'reflexão condicional'
    if incoming[n]-{n}:return 'cadeia sem raiz'
    if n in incoming[n]:return 'só autorreferência'
    return 'sem entrada'
def fmt(ns):return ' '.join(map(str,sorted(ns)))
empty={n for n,v in c.items() if [o for i,o,a,s in v if o!='nop']==['ret']}
def report(n):
    e=stages[stage(n)][n] if n in live else None
    return [n,token(n),name(n),m[n]['classe'],m[n]['instrucoes'],status(n),int(n in empty),fmt(incoming[n]),fmt(adj[n]),fmt(cycles[n]),e[0] if e else '',e[2] if e else '',e[3] if e else '',fmt(e[5]) if e else '',path(n)]
columns='rid token metodo corpo instrucoes classe vazio origens destinos ciclo predecessor IL mecanismo requisitos caminho'
emit('metodos',columns,[report(n) for n in sorted(m)])
emit('sem_caminho',columns,[report(n) for n in sorted(m) if n not in live])
emit('vazios',columns,[report(n) for n in sorted(empty)])
emit('arestas','origem destino IL mecanismo nivel requisitos evidencia habilitada',[[n,t,i,kind,l,fmt(req),d,int(enabled(e,live))] for e in edges for n,t,i,kind,l,req,d in [e]])
for start in range(0,len(external),6000):emit('externos_'+str(start//6000+1),'rid IL opcode token', [x[:4] for x in external[start:start+6000]])
emit('reflexao','rid IL simbolo origem_alcancavel',[x+[int(x[0] in live)] for x in reflections])
emit('vinculos','rid IL classe propriedade mecanismo get set',binds)
emit('virtuais','rid IL declarado resolvido metodo',dispatch)
emit('ativacoes','rid IL alvo classe requisitos uso habilitada',[x+[int(x[0] in live and all(int(t) in live for t in x[4].split()))] for x in sub])
emit('inicializadores','rid tipo nivel origens origens_atingidas',[[n,typ(n),stage(n),fmt(incoming[n]),fmt(incoming[n]&set(live))] for n in ctors.values()])
type_rows=[]
for key,y in types.items():
    ids={n for n in m if m[n]['titular']==key}
    type_rows.append([key,y['nome'],len(ids),len(ids&set(live)),len(ids-set(live)),fmt(ids-set(live))])
emit('tipos','token tipo metodos com_caminho sem_caminho rids_sem_caminho',type_rows)
print(Counter(map(status,m)),Counter(status(n) for n in empty))
print('CIL',sum(len(c.get(n,[])) for n in live),Counter((n in live,r['classe']) for n,r in m.items()))
print('SCC',len(set(tuple(q) for q in cycles.values() if q)),Counter(e[3] for e in edges),Counter(x[3] for x in sub if x[0] in live))
print('matriz',len(live),sum(enabled(e,live) for e in edges),len(reflections))
# A ligação entre família e módulo é verificada nos dois sentidos.
isolated=set(range(1361,1398))
assert not isolated.intersection(live)
assert not [(u,t) for u,t,*_ in edges if t in isolated and u not in isolated]
assert not [(n,i) for n,v in c.items() if n not in isolated for i,o,a,s in v if 'MemoryFreeze' in s or 'IrregularMemoryScan' in s]
family={x['token'] for x in types.values() if 'MemoryFreeze' in x['nome'] or 'IrregularMemoryScan' in x['nome']}
assert not [x for x in read('arquitetura/dependencias') if x['destino'] in family and x['origem'] not in family]
assert len([x for x in slots.values() if 1361<=int(x['rid'])<=1386 and not x['candidatos_por_tipo']])==13
assert all(x not in live for x in (87,78,1340,1342,1346,1348,1165,743,4,634))
assert {132,1341,1345,363,364,1102,1103,1107,1109,632,5}<=set(live)
assert [len(x) for x in stages]==[18,824,1195,1196]
assert len(binds)==217 and all(x[5] for x in binds)
assert len(sub)==738 and len(dispatch)==52 and len(edges)==6224
assert sum(int(x['instrucoes']) for x in m.values())==76520
assert sum(len(c.get(n,[])) for n in live)==71993
assert len(empty)==28 and len(empty&set(live))==20
assert len(refs[4])==14 and not refs[87] and len(refs[132])==1
assert sum(1 for n in ctors.values() if n in live)==12
assert len([t for t in types if int(types[t]['metodos']) and not any(m[n]['titular']==t for n in live)])==11
emit('familias','rid metodo classe IL opcode operando simbolo',[[n,name(n),status(n),i,o,a,s] for n in sorted(isolated) for i,o,a,s in c.get(n,[])])
emit('ciclos','grupo tamanho rids com_caminho',[[q[0],len(q),fmt(q),fmt(set(q)&set(live))] for q in sorted(set(tuple(q) for q in cycles.values() if q))])
emit('predicados','rid IL alvo requer habilitado',[[n,i,t,fmt(req),int(enabled(e,live))] for e in edges for n,t,i,kind,l,req,d in [e] if req])

# Um arquivo DOT por grafo, com locais e condições detalhados em arestas.csv.
from json import dumps
def quote(value):return dumps(value,ensure_ascii=False)
dot=['digraph FMRTE {','  graph [rankdir=LR,overlap=false];','  node [shape=box,style=filled,fontname="DejaVu Sans"];']
colors=['#b5ead1','#bee3f8','#ddd6fe','#fce6a7','#e2e8f0']
for n in sorted(m):
    label=quote(str(n)+' '+name(n))
    dot.append(f'  n{n} [label={label},fillcolor="{colors[stage(n)]}"];')
groups=defaultdict(set)
for e in edges:
    n,t,i,kind,l,req,d=e
    groups[n,t,enabled(e,live)].add(kind+(' +'+fmt(req) if req else ''))
for (n,t,on),labels in sorted(groups.items()):
    style='solid' if on else 'dashed'
    dot.append(f'  n{n} -> n{t} [style={style},label={quote(" / ".join(sorted(labels)))}];')
dot.append('}')
data=('\n'.join(dot)+'\n').encode()
p=Path('alcance/global.dot')
if '--gerar' in sys.argv:p.write_bytes(data)
assert p.read_bytes()==data
assert set(stages[0])<=set(stages[1])<=set(stages[2])<=set(stages[3])
assert not (isolated & set(stages[3]))
assert all(q in solve(3,n) for n,q in [(1368,1372),(1369,1373),(1370,1374)])
assert 1394 not in solve(3,1388) and 1394 not in solve(3,1392)
assert all(m[n]['classe']=='runtime' for n in range(1375,1387))
assert not any(k in live for k in [1104,1105,1343,1394])
assert sum(1 for n in live if method(n)=='.cctor')==12
assert sum(1 for n,t,i,kind,l,req,d in edges if kind=='Thread.Start' and n in live)==1
print('DOT',len(groups),'11.4 OK')
