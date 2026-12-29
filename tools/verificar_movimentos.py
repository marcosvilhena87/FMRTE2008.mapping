"""Testes da Fase 04.5 com memória e controles locais simulados."""
from tempfile import TemporaryDirectory
from itertools import combinations
from movimentos import Path,gerar,rows,load,out,token,builds,mask,assinado
from verificar_playerinfo import interpretar
from verificar_player import Modelo

m,c=load()
with TemporaryDirectory() as tmp:
    presets=gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(out/f.name).read_bytes(),f

assert len(rows('player/movimentos/cil'))==6478
assert len(rows('player/movimentos/auditoria'))==512
assert len(rows('player/movimentos/combinacoes'))==36
assert [x['chave'] for x in rows('player/movimentos/bits')]==list(map(str,range(4000,4048)))+['']*16
assert {n for n in m if any(x[2]=='0x040002D3' for x in c[n])}=={674,675,715,716}
for k,origens in [(21,{15}),(674,{19}),(675,{20}),(16,{19,*range(22,31)}),(15,{20})]:
    assert {n for n in m if any(x[2]==token(k) for x in c[n])}==origens
assert [x[2] for x in c[20] if x[1].startswith('call')]==[token(15),token(675),token(749)]
assert [x[2] for x in c[19] if x[1]=='call'][:2]==[token(18),token(14)]
assert not any(x[2]==token(675) or x[2]=='0x040002D3' for x in c[1085])
assert any(x[0]=='IL_00C4' and x[1]=='stfld' and x[2]=='0x040002BF' for x in c[1085])
assert [x[2] for x in c[11] if x[1]=='call']==[token(13)]
assert [x[2] for x in c[12] if x[1]=='call']==[token(14)]


class Lista(list):
    def __init__(self):
        super().__init__([0]*48)
        self.indices=[]

    def __setitem__(self,i,v):
        self.indices.append(i)
        super().__setitem__(i,v)


def aplicar(ui,v):
    interpretar(16,ui,assinado(v))


def checar(ui,v):
    assert list(ui)==[(v>>i)&1 for i in range(48)]
    assert interpretar(15,ui)==v


ui=Lista()
interpretar(13,ui)
checar(ui,mask)
interpretar(14,ui)
checar(ui,0)
assert ui.indices==list(range(48))*2
for a,b in combinations(range(48),2):
    ui=Lista()
    v=(1<<a)|(1<<b)
    aplicar(ui,v)
    checar(ui,v)
all_masks=set()
for combo in range(512):
    ui=Lista()
    v=0
    for j in range(9):
        if combo>>j&1:
            aplicar(ui,presets[22+j])
            v|=presets[22+j]
    checar(ui,v)
    all_masks.add(v)
assert len(all_masks)==512 and bin(v).count('1')==23
print('União dos nove presets',hex(v))
for a,b in combinations(presets.values(),2):
    ui=Lista()
    for x in (b,a,b):
        aplicar(ui,x)
    checar(ui,a|b)

for i in range(64):
    v=1<<i
    for low in (0,0x800000000081):
        ui=Lista()
        try:
            aplicar(ui,v|low)
        except IndexError:
            assert i>=48 and ui.indices[-1]==i
        else:
            assert i<48
        checar(ui,(v|low)&mask)
for n in (1,7,8,9,15,16,63,64,65):
    resultado=interpretar(21,None,[1]*n)
    assert resultado==[255]*(n//8)+([0] if n%8 else [])

for build in builds:
    vm=Modelo(build)
    for tipo,d in [(0,208),(1,-84)]:
        p=10000
        for i in range(64):
            v=assinado(1<<i)
            vm.mem[p+d]=v
            obj={'type':tipo}
            vm.run(715,obj,p)
            assert vm.run(674,obj)==v
            vm.writes.clear()
            vm.run(716,obj)
            assert [(a,b) for a,b,k in vm.writes if k==602]==[(p+d,v)]
            ui=Lista()
            try:
                aplicar(ui,1<<i)
            except IndexError:
                assert i>=48
                continue
            vm.run(675,obj,interpretar(15,ui))
            vm.writes.clear()
            vm.run(716,obj)
            assert [(a,b) for a,b,k in vm.writes if k==602]==[(p+d,v)]
        vm.mem[p+d]=-1
        vm.run(715,obj,p)
        vm.run(675,obj,interpretar(15,[1]*48))
        vm.writes.clear()
        vm.run(716,obj)
        assert (p+d,mask,602) in vm.writes
print('512 percursos diretos, 384 com tela, 128 máscaras isoladas ou mistas, 1128 pares e 512 combinações de presets.')
assert [(x['bit'],x['chave']) for x in rows('player/movimentos/revisao')]==[
    (x['bit'],x['chave']) for x in rows('player/movimentos/bits')[:48]]
