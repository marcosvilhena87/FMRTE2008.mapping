"""Conferência offline e interpretação parcial de Coach em memória sintética."""
from coach import *
from tempfile import TemporaryDirectory
from collections import Counter
def table(name):return rows('coach/'+name)
m,c=load()
with TemporaryDirectory() as d:
    gerar(Path(d))
    for f in Path(d).glob('*.csv'):assert f.read_bytes()==(out/f.name).read_bytes(),f
assert len(table('inventario'))==178+151+62
assert len(table('atributos'))==40 and sum(int(x['escala']) for x in table('atributos'))==15
assert Counter(x['tipo'] for x in table('paginas'))=={'0':4,'1':7,'2':3}
assert len(table('auditoria'))==2000 and len(table('pares'))==1064
assert sum(bool(x['RID_W']) for x in table('pares'))==936
assert len(table('constantes'))==424
assert len(table('vinculos'))==63
for x in table('atributos'):
    assert any(r['chave']=='lblStaff'+x['propriedade'] for r in table('idiomas')),x
for t,name in enumerate(('ACTUAL_NON_PLAYER','ACTUAL_PLAYER_AND_NON_PLAYER','HUMAN_NON_PLAYER')):
    delta=(52,292,668)[t]
    assert {int(x['inicio']) for x in table('heranca') if x['classe']==name and x['base']=='PERSON'}=={delta}
    assert any(x['classe']==name and int(x['delta'])==delta and int(x['tabela'],16)==(22742756,22977756,22732836)[t] for x in table('tabelas'))
# Modelo de pilha. Os auxiliares externos devolvem objetos e valores sintéticos.
def run(n,args,p,mem,log,contract=True,fail=None):
    local={}
    stack=[]
    push=stack.append
    pop=stack.pop
    code=c[n]
    labels={x[0]:j for j,x in enumerate(code)}
    pc=0
    while True:
        i,o,a,s=code[pc]
        pc+=1
        if o.startswith('ldarg.'):push(args[int(o[-1])])
        elif o=='starg.s':args[int(a)]=pop()
        elif o.startswith('ldloc.'):push(local[int(o[-1])])
        elif o.startswith('stloc.'):local[int(o[-1])]=pop()
        elif o.startswith('ldc.i4'):push(numero(code[pc-1]))
        elif o=='ldnull':push(None)
        elif o=='ldsfld':push(p[a][0])
        elif o=='ldfld':push(pop()[a])
        elif o=='stfld':
            v=pop()
            pop()[a]=v
        elif o=='add':push(pop()+pop())
        elif o=='sub':
            b=pop()
            push(pop()-b)
        elif o=='switch':
            k=pop()
            targets=re.findall('IL_....',a)
            if 0<=k<len(targets):pc=labels[targets[k]]
        elif o=='br':pc=labels[a]
        elif o in ('brfalse.s','brtrue.s'):
            v=pop()
            if (v is not None and v!=0)==(o=='brtrue.s'):pc=labels[a]
        elif o=='pop':pop()
        elif o=='ret':
            if n in (1178,1179,1180,1181,1204):
                assert len(stack)==1
                return pop()
            assert not stack
            return
        elif o in ('newobj','call','callvirt'):
            r=rid(a)
            if r in (597,598,599):
                addr=pop()
                log.append((n,i,'R',addr))
                push(mem[addr])
            elif r in (603,604,605):
                val,addr=pop(),pop()
                log.append((n,i,'W',addr))
                if addr!=fail:mem[addr]=val
                push(int(addr!=fail))
            elif r in (1178,1179,1180,1181,1204):push(run(r,[pop()],p,mem,log))
            elif r==1205:
                val,obj=pop(),pop()
                run(r,[obj,val],p,mem,log)
            elif r==1314:
                obj={}
                run(1315,[obj,pop()],p,mem,log)
                push(obj)
            elif r==1316:run(r,[pop()],p,mem,log,fail=fail)
            elif r==1319:push((pop(),pop()))
            elif r==653:push({'S':pop()})
            elif r==354:push({})
            elif r==356:
                addr,obj=pop(),pop()
                obj['C']=addr
                push(contract and addr!=0)
            elif r in (673,357):log.append((n,i,'obj',pop()))
            else:raise AssertionError((n,i,s))
        else:raise AssertionError((n,i,o))
a=table('auditoria')
for k,v in enumerate(versoes):
    p=offsets(c,k)
    for t in range(3):
        entries=[x for x in a if int(x['build'])==v and int(x['tipo'])==t]
        assert Counter(x['sentido'] for x in entries)=={'R':(89,89,88)[t],'W':(79,74,81)[t]}
        bases=dict(P=2000,T=4000,S=5000,R=6000,H=7000,C=8000)
        mem={i:(i%193)+1 for i in range(1100,8100)}
        mem.update({2000+(-8,-16,-624)[t]:4000,2204:5000,2160:6000,6000:8000,2208:7000,7008:1,7004:9000})
        expected={(int(x['RID']),x['IL'],x['sentido'],bases[x['base']]+int(x['delta'])) for x in entries if int(x['RID']) in (1232,1233,1315,1316,1178,1179,1180,1181)}
        log=[]
        obj={}
        run(1232,[obj,2000,t],p,mem,log)
        for x in table('atributos'):
            prop=obj[c[1232][next(j for j,y in enumerate(c[1232]) if y[3].endswith('::Attributes'))][2]]
            prop[x['campo']]=220
        for x in entries:
            if x['grupo']=='Coach' and x['sentido']=='W':mem[2000+int(x['delta'])]=0
        before=mem.copy()
        run(1233,[obj],p,mem,log)
        actual=[x for x in log if x[2]!='obj']
        assert set(actual)==expected and len(actual)==len(expected)
        assert [x[3] for x in log if x[2]=='obj']==[{'S':5000},{'C':8000}]
        assert all(mem[i]==220 for i in range(4028,4068))
        assert all(mem[x[3]]==x[3]%193+1 for x in actual if x[0]==1233)
        for _,_,op,addr in actual:
            if op!='W':continue
            temp=before.copy()
            run(1233,[obj],p,temp,[],fail=addr)
            assert temp==mem|{addr:before[addr]}
        temp=before.copy()
        temp[2160]=0
        obj={}
        trace=[]
        run(1232,[obj,2000,t],p,temp,trace)
        run(1233,[obj],p,temp,trace)
        assert not any(i=='IL_0034' and n==1233 or n==1181 and i=='IL_0015' for n,i,_,_ in trace)
# Exhaustão dos bytes nos dois multiplicadores dos acessores.
for x in table('atributos'):
    for factor in (1,5):
        for byte in range(256):
            y=byte
            for n in (int(x['get']),int(x['set'])):
                for _,o,_,_ in c[n]:
                    if o=='div':y//=factor
                    if o=='mul':y*=factor
                    if o=='conv.u1':y&=255
            assert y==(byte-byte%factor if x['escala']=='1' else byte)
print('OK. 12 combinações de perfil, 664 falhas diretas, 20480 ciclos de escala.')
for x in table('efeito_perfis'):
    n=int(x['RID'])
    assert [numero(z) for z in c[n] if z[1].startswith('ldc.i4')]==[int(x[k]) for k in ('byte_direto','CA','PA')]
    assert int(x['byte_escalado'])==int(x['byte_direto'])*int(x['multiplicador'])
    assert int(x['grava_CA_PA'])==(x['tipo']!='1')
assert len(table('efeito_perfis'))==42
assert all(not any(y[2]==token(749) for y in c[n]) for n in (193,194,195,196,206,264))
assert all(next(z[2] for z in c[n] if z[1]=='switch').split(', ')[1]==target for n,target in [(1232,'IL_0027'),(1233,'IL_02C4')])
for row in table('builds'):
    k=versoes.index(int(row['build']))
    p=offsets(c,k)
    markers=[int(row[key]) for key in ('comum','hibrido','humano')]
    assert [p[a][0] for i,o,a,s in c[1177] if o=='ldsfld' and 'Offset' in s]==markers
    assert len(set(markers))==3
    for kind,(person,non) in enumerate([(52,0),(292,232),(668,0)]):
        subset=[x for x in a if x['build']==row['build'] and x['tipo']==str(kind) and x['sentido']=='R']
        adj={x['campo']:person-non+int(x['delta']) for x in subset if x['base']=='P'}
        assert adj['T']==44
        prefix='Gamer' if kind==2 else 'Coach'
        assert [adj[prefix+key] for key in ('HomeRep','CurRep','WorldRep','CA','PA')]==[j+8*(kind==1) for j in (8,10,12,14,16)]
print('OK. 42 perfis projetados e comparação algébrica das bases da 52395.')
