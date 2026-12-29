"""Verificação independente de cenários sobre um subconjunto fechado do CIL."""
from tempfile import TemporaryDirectory
from pesquisa import gerar, load, rows, Path, inteiro, rid, token, tipos, ramos

m,c=load()


def simular(n,campos,memoria,consultas):
    seq=c[n]
    ips={x[0]:i for i,x in enumerate(seq)}
    pilha=[]
    locais={}
    ip=0
    for _ in range(100):
        x=seq[ip]
        _,o,a,s=x
        ip+=1
        if o=='ldarg.0':
            pilha.append(3)
        elif o=='ldfld':
            pilha.pop()
            pilha.append(campos['gameLoaded'])
        elif o=='ldsfld':
            pilha.append(campos[s.split('::')[-1]])
        elif o.startswith('ldc.i4'):
            pilha.append(inteiro(x))
        elif o.startswith('ldloc.'):
            pilha.append(locais[o[-1]])
        elif o.startswith('stloc.'):
            locais[o[-1]]=pilha.pop()
        elif o=='dup':
            pilha.append(pilha[-1])
        elif o in ('add','mul','beq.s','bne.un.s'):
            b=pilha.pop()
            v=pilha.pop()
            if o=='add':
                pilha.append(v+b)
            elif o=='mul':
                pilha.append(v*b)
            elif (v==b)==(o=='beq.s'):
                ip=ips[a]
        elif o=='brfalse.s':
            if not pilha.pop():
                ip=ips[a]
        elif o=='call':
            k=rid(a)
            if k==599:
                pilha.append(memoria[pilha.pop()])
            elif k==110:
                return pilha[-2],chr(pilha[-1])
            elif k==1098:
                pilha.append(888)
            else:
                assert pilha.pop()==(7 if k==1005 else 888)
                pilha.append(consultas.get(k,-1))
        elif o=='ret':
            return pilha.pop() if pilha else None
        else:
            raise AssertionError(x)
    raise AssertionError('Caminho inesperado')


def dados(nome):
    return rows('pesquisa/'+nome)


with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(Path('pesquisa')/f.name).read_bytes(),f
ids={int(x['rid']) for x in dados('metodos')}
assert {n for n,v in m.items() if int(v['titular'],16)&0xffffff in tipos}<=ids
assert len(ids)==327 and sum(len(c[n]) for n in ids)==18064
for n in ids:
    assert len(c[n])==int(m[n]['instrucoes'])
p=dados('paginas')
assert len(p)==29 and len({x['chave'] for x in p})==21 and len({x['load'] for x in p})==14
assert {x['chave'] for x in p if x['chave']!=x['currentPage']}=={'playerStaffPrefMoves'}
assert [int(x['modo']) for x in dados('dialogos')]==[0,0,1,2,3,1,2,3,4,6,0,4]
assert sum(x[1]=='newobj' and x[3]=='FM_Editor.searchForm::.ctor' for l in c.values() for x in l)==12
assert ramos(c[486])[1:4]==['IL_0052']*3
assert [(x['receptor'],int(x['destino'])) for x in dados('eventos') if x['origem']=='95']==[
    ('ldloc.'+str(i),k) for i,k in [(0,99),(2,96),(1,98),(1,101),(0,102),(2,103)]]
for k in (90,97,100,588,589,981,983):
    assert not any(x[2]==token(k) for l in c.values() for x in l),k
assert len(dados('limites'))==21
assert {x['campo'].split('::')[-1] for x in dados('perfis') if x['v802a']!=x['v802b']}=={
    'OffsetNation','OffsetStaff','OffsetPlayerStaff','OffsetGamer'}
for build in ('v800','v801','v802a','v802b'):
    campos={x['campo'].split('::')[-1]:int(x[build]) for x in dados('perfis')
            if x['campo'].split('::')[-1] in ('OffsetStaff','OffsetPlayerStaff','OffsetGamer','OffsetNation','OffsetClub')}
    campos.update(_ListPtr=100,_teamsListPtr=100)
    for campo,valor in [('OffsetStaff',0),('OffsetPlayerStaff',1),('OffsetGamer',2),('',-1)]:
        assert simular(1177,campos,{112:500,500:campos.get(campo,0)}, {})==valor
    for campo,valor in [('OffsetNation',110),('OffsetClub',99),('',122)]:
        mem={112:500,500:campos.get(campo,0)}
        assert simular(1005,campos,mem,{})==valor
        assert simular(1004,campos,mem,{})==(valor==110)
for chamadas,esperado in [({},None),({1003:7,1005:99,773:1},(7,'c')),
        ({1003:7,1005:110,515:1},None),({1003:7,1005:122,773:1},None),
        ({773:4,515:1},(4,'p')),({515:1,297:5},(1,'n')),({297:5},(5,'l'))]:
    assert simular(169,{'gameLoaded':True},{},chamadas)==esperado
assert simular(169,{'gameLoaded':False},{},{773:1}) is None
print('327 métodos, 18064 instruções, 40 classificações e 8 caminhos de tela conferidos.')
