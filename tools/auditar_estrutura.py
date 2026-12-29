"""Fase 11.2. Na raiz, use Python sem -O. --gerar requer a imagem."""
import sys,csv,io,runpy
from pathlib import Path
from collections import Counter,defaultdict
from tempfile import TemporaryDirectory
from league import load,check_image,token
if not __debug__:raise RuntimeError('Execute sem -O')
def read(path):
    with open(path+'.csv',encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def index(path,col='token'):
    v=read(path)
    d={r[col]:r for r in v}
    assert len(d)==len(v)
    return d
gen='--gerar' in sys.argv
args=[x for x in sys.argv[1:] if x!='--gerar']
def emit(name,head,data):
    b=io.StringIO(newline='')
    w=csv.writer(b,lineterminator='\n')
    w.writerow(head.split())
    w.writerows(data)
    p=Path('estrutura',name+'.csv')
    if gen:p.write_bytes(b.getvalue().encode())
    assert p.read_bytes()==b.getvalue().encode(),p
    print(name,len(data))
m,c=load()
if gen:assert len(args)==2
if args:
    image=Path(args[0])/'FMRTE.exe'
    check_image(image,args[1],c,sorted(m))
    with TemporaryDirectory() as d:
        orig=sys.argv
        try:
            sys.argv=['tools/inventario.py',str(image),d]
            raw=runpy.run_path(sys.argv[0])
        finally:sys.argv=orig
        files=list(Path(d).glob('*.csv'))
        assert len(files)==10
        for f in files:assert f.read_bytes()==Path('inventario',f.name).read_bytes(),f
        extra=[]
        for typ,p,b in raw['tables'][11].values():
            assert typ==8 and p%4==0
            extra.append([raw['token'](4,p>>2),'Int32',int.from_bytes(raw['blob'](b),'little',signed=True)])
        for off,f in raw['tables'][16].values():extra.append([raw['token'](4,f),'FieldLayout',off])
        emit('constantes_layout','token especie valor',extra)
extra=index('estrutura/constantes_layout')
assert Counter(x['especie'] for x in extra.values())=={'Int32':69,'FieldLayout':3}
cats=['definicoes','campos','metodos','propriedades','eventos']
D,F,M,P,E=[index('inventario/'+k) for k in cats]
T=index('arquitetura/tipos')
C=index('common/cobertura')
R=index('inventario/referencias')
A=index('inventario/tipos','TypeDef')
assert set(A)==set(D)==set(T) and set(M)==set(C) and set(extra)<=set(F)
rel={(x['origem'],x['relacao'],x['destino']) for x in read('inventario/relacoes')}
assert len(rel)==5314
deps=defaultdict(list)
for x in read('arquitetura/dependencias'):
    assert x['origem'] in T and x['evidencias']
    deps[x['origem']].append(x)
cycles=defaultdict(set)
for x in read('arquitetura/ciclos'):
    cycles[x['origem']].add(x['grafo']+'/'+x['componente'])
counts=defaultdict(Counter)
for cat,tab,tag,size in zip(cats,[D,F,M,P,E],[2,4,6,23,20],[100,1554,1421,301,8]):
    assert list(tab)==[f'0x{tag:02X}{j:06X}' for j in range(1,size+1)]
    for k,x in tab.items():
        t=x['titular']
        assert x['assinatura'] and x['acesso']
        if tag!=2:
            assert t in D and (k,'declarado_em',t) in rel
            counts[t][cat]+=1
        if tag in (4,6):
            assert x['acesso']==['privateScope','private','private protected','internal','protected','protected internal','public'][int(x['flags'],16)&7]
        if tag in (4,6,23):assert bytes.fromhex(x['blob'])
types=[]
for k,x in D.items():
    y=T[k]
    assert x['nome']==y['nome'] and x['titular']==y['titular'] and x['tipo_ou_base']==y['base']
    assert x['acesso']==['internal','public','public','private','protected','internal','private protected','protected internal'][int(x['flags'],16)&7]
    for cat in cats[1:]:assert counts[k][cat]==int(y[cat])
    for label,tab in [('Field',F),('MethodDef',M)]:
        ids=[int(j[4:],16) for j,v in tab.items() if v['titular']==k]
        assert len(ids)==int(A[k][label+'_quantidade'])
        if ids:assert ids==list(range(int(A[k][label+'_inicio']),ids[-1]+1))
    if x['titular']:assert (k,'aninhado_em',x['titular']) in rel
    for edge,col in [('herda','base'),('implementa','interfaces')]:
        names=[(D.get(b) or R[b])['nome'] for a,e,b in rel if a==k and e==edge]
        assert names==([y[col]] if y[col] else []),(k,names,y[col])
    seen={k}
    owner=x['titular']
    while owner:
        assert owner not in seen
        seen.add(owner)
        owner=D[owner]['titular']
    di=sorted({z['destino'] for z in deps[k] if z['biblioteca']=='FMRTE'})
    de=sorted({z['destino'] for z in deps[k] if z['biblioteca']!='FMRTE'})
    assert set(di)<=set(T)
    types.append([*y.values(),x['acesso'],x['modificadores'],len(deps[k]),' '.join(di),' '.join(de),' '.join(sorted(cycles[k]))])
assert sum(map(len,deps.values()))==2359
emit('tipos',' '.join(next(iter(T.values())))+' acesso modificadores vinculos internos externos ciclos',types)
access={};links=[]
for j,x in {**P,**E}.items():
    pairs=dict(p.split('=') for p in x['acessores'].split())
    assert (set(pairs) in ({'get'},{'get','set'}) if j in P else set(pairs)=={'add','remove'})
    vis=dict(p.split('=') for p in x['acesso'].split())
    for role,k in pairs.items():
        y=M[k]
        assert k not in access and (j,role,k) in rel and y['titular']==x['titular']
        assert y['nome']==role+'_'+x['nome'] and vis[role]==y['acesso']
        assert 'specialname' in y['modificadores']
        typ=x['tipo_ou_base']
        assert y['tipo_ou_base']==(typ if role=='get' else 'void')
        if role=='get':assert y['assinatura'].endswith('()')
        else:assert '('+('class ' if j in E else '')+typ+' ' in y['assinatura'],y
        if j in P:assert x['assinatura'].split()[0]==y['assinatura'].split()[0]
        access[k]=j+' '+role
        links.append([j,x['titular'],x['nome'],role,k,y['assinatura'],y['acesso'],y['modificadores']])
assert len(access)==597
emit('acessores','origem titular nome funcao metodo assinatura acesso modificadores',links)
ops={'ldfld':'L','ldsfld':'L','stfld':'E','stsfld':'E','ldflda':'A','ldsflda':'A'}
sites=defaultdict(list)
touch=defaultdict(lambda:defaultdict(set))
for n,v in c.items():
    for i,o,a,s in v:
        if a in F:
            assert o in ops and s==D[F[a]['titular']]['nome']+'::'+F[a]['nome']
            sites[a].append((token(n),i,o))
            touch[token(n)][ops[o]].add(a)
old=Counter((x['campo'],x['metodo'],i,x['opcode']) for x in read('cil/acessos') for i in x['locais'].split())
new=Counter((k,*v) for k,values in sites.items() for v in values)
external=Counter((a,token(n),i,o) for n,v in c.items() for i,o,a,s in v if o in ops and a not in F)
assert old==new+external and sum(external.values())==7
states={};fields=[];counts=Counter()
for k,x in F.items():
    t=x['titular']
    hit=Counter(ops[o] for _,_,o in sites[k])
    if 'literal' in x['modificadores']:
        assert not hit and extra[k]['especie']=='Int32'
        cat='literal'
    elif not hit:
        if x['nome']=='value__' and T[t]['base']=='System.Enum':cat='suporte enum'
        elif T[t]['base']=='System.ValueType' and 'ProcessMemoryReaderApi+' in T[t]['nome']:cat='layout nativo'
        else:cat='sem uso direto'
    else:cat=''.join(j for j in 'LEA' if hit[j])
    counts[cat]+=1
    states[k]=cat
    fields.append([k,t,T[t]['nome'],x['nome'],x['tipo_ou_base'],cat,hit['L'],hit['E'],hit['A'],extra.get(k,{}).get('valor',''),' '.join(h+'/'+i+'/'+o for h,i,o in sites[k])])
assert counts=={'LE':1412,'EA':1,'E':24,'L':18,'literal':69,'suporte enum':12,'layout nativo':17,'sem uso direto':1}
assert states['0x040002F3']=='sem uso direto' and states['0x040002F1']=='LE'
emit('campos','token titular classe nome tipo perfil leituras escritas enderecos constante_ou_offset locais',fields)
pairs=[]
for k,x in {**P,**E}.items():
    a=dict(z.split('=') for z in x['acessores'].split())
    get=a.get('get') or a.get('add')
    put=a.get('set') or a.get('remove')
    common=touch[get]['L']&touch[put]['E']
    if k in E:
        assert common and common==touch[get]['E'] and common==touch[put]['L']
        for role,method in a.items():
            assert any(s.endswith('::'+{'add':'Combine','remove':'Remove'}[role]) for i,o,u,s in c[int(method[4:],16)])
        cat='evento'
    elif not put:cat='somente leitura'
    elif common:cat='campo compartilhado'
    else:
        assert T[x['titular']]['nome'].endswith('.clickableLabel')
        common=touch[get]['L']&touch[put]['L']
        assert common and any('::set_' in s for i,o,u,s in c[int(put[4:],16)])
        cat='controle interno'
    states[k]=cat
    pairs.append([k,x['nome'],cat,get,put,' '.join(sorted(common)),' '.join(sorted(touch[get]['L'])),' '.join(sorted(touch[put]['E']))])
emit('pares','token nome perfil get_add set_remove comuns leituras_primeiro escritas_segundo',pairs)
handlers={int(x['handler']) for x in read('interface/eventos')}
params=defaultdict(list)
for r in read('inventario/parametros'):
    assert r['metodo'] in M
    params[r['metodo']].append(r['posicao']+'='+r['nome'])
assert sum(map(len,params.values()))==1280
imp=index('inventario/importacoes','metodo')
notes=[]
for k,x in M.items():
    n=int(k[4:],16)
    r=m[n]
    assert r['titular']==x['titular'] and r['nome']==T[x['titular']]['nome']+'::'+x['nome']
    assert r['classe']==C[k]['classe'] and C[k]['matrizes'] and r['RVA']==x['RVA']
    assert (k in imp)==(r['classe']=='PInvoke')
    v=c.get(n,[])
    assert len(v)==int(r['instrucoes']) and bool(v)==(r['classe']=='CIL')
    seq=[o for i,o,a,s in v if o!='nop']
    if not v:cat=r['classe']
    elif seq==['ret']:cat='ret UI' if n in handlers else 'ret'
    elif seq==['ldnull','ret']:cat='retorna null'
    elif any('NotSupportedException::' in s for i,o,a,s in v):cat='ramo não suportado'
    else:cat='CIL'
    states[k]=cat
    if cat!='CIL':
        notes.append([n,k,r['nome'],cat,imp.get(k,{}).get('simbolo',''),r['arquivo'],' '.join(i for i,o,a,s in v if o in ('ret','throw') or 'NotSupportedException' in s)])
assert Counter(z[3] for z in notes)=={'runtime':40,'PInvoke':6,'ret UI':17,'ret':11,'retorna null':2,'ramo não suportado':3}
emit('revisao','rid token nome perfil simbolo arquivo IL',notes)
records=[]
for cat,tab in zip(cats,[D,F,M,P,E]):
    for k,x in tab.items():
        t=k if cat=='definicoes' else x['titular']
        records.append([cat,*x.values(),T[t]['grupo'],T[t]['papel'],states.get(k,'tipo'),access.get(k,''),' '.join(params.get(k,[])),C.get(k,{}).get('instrucoes','')])
assert len(records)==3384 and len(states)==3284
emit('matriz','categoria '+' '.join(next(iter(D.values())))+' grupo papel_do_tipo perfil acessor_de parametros instrucoes',records)
assert Counter(v[2] for v in pairs)=={'campo compartilhado':270,'controle interno':10,'evento':8,'somente leitura':21}
assert not any('OffsetPlayerNationPtr' in s for v in c.values() for i,o,a,s in v)
assert {int(h[4:],16) for h,i,o in sites['0x040002F1']}=={747,749,754,755,756}
assert len(new)==14212 and len(external)==7
for j,t in T.items():
    seen=set()
    while j in T:
        assert j not in seen
        seen.add(j)
        j=next((b for a,e,b in rel if a==j and e=='herda'),None)
print('11.2 OK',counts)
