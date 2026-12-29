"""Caracterização da personalidade no original. Endereços e controles simulados."""
from tempfile import TemporaryDirectory
from personalidade import gerar,out,rows,load,Path,builds,token,rid
from verificar_playerinfo import interpretar
from verificar_player import Modelo

m,c=load()
with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(out/f.name).read_bytes(),f
mapa=rows('player/personalidade/mapa')
audit=rows('player/personalidade/auditoria')
bind=rows('player/personalidade/vinculos')
assert len(audit)==160 and len(mapa)==8 and len(bind)==16
assert len({tuple(x[k] for k in ('build','pessoa','classe','propriedade')) for x in audit})==160
assert [x['propriedade'] for x in mapa]==['Adaptability','Ambition','Loyalty','Pressure',
                                         'Professional','Sportmanship','Temperament','Controversy']
assert all([int(x[k]) for x in mapa]==list(range(28,36)) for k in builds)
assert all(len(c[n])==int(m[n]['instrucoes']) for n in range(653,674))
assert c[248]==c[407] and c[242]==c[401] and c[247]==c[406]
for n in (263,422):
    assert {x['propriedade'] for x in bind if int(x['load'])==n}=={x['propriedade'] for x in mapa}
    for i,x in enumerate(c[n]):
        if x[3].endswith('::Personality'):
            assert [y[1] for y in c[n][i+2:i+4]]==['ldc.i4.0','ldc.i4.1']
for n in (248,407):
    for v in [-1,0,*range(1,22),255,'abc',2147483648]:
        box=[str(v)]
        interpretar(n,None,box)
        assert int(box[0])==(1 if v in ('abc',2147483648) else min(20,max(1,v)))
assert not any(x[2]==token(648) for n in range(653,674) for x in c[n])
assert {n for n in m if any(x[2]==token(673) for x in c[n])}=={749,1233}
assert {n for n in m if any(x[2]==token(653) for x in c[n])}=={747,1232}
assert not any(x[2]==token(782) for n in m for x in c[n])
assert [x[2] for x in c[1085] if x[1]=='switch'][0][1:-1].split(', ')[4]=='IL_01E9'
assert [x[3] for x in c[1081] if x[1]=='ldstr'][4]=="'5009'"
assert any(x[3].endswith('::get_CheckedIndices') for x in c[1085])
assert [x[2] for x in c[1232] if x[1]=='switch']==['(IL_009A, IL_0027, IL_0136)']


def resolver(classe,subtipo):
    if classe=='Player':
        assert any(x[:3]==('IL_00B7','bne.un.s','IL_00CC') for x in c[747])
        inicio='IL_00B9' if subtipo==1 else 'IL_00CC'
        return next(rid(a) for at,o,a,s in c[747] if at>=inicio and o=='call')
    seq=c[1232]
    ip={x[0]:i for i,x in enumerate(seq)}
    i=ip[next(x[2] for x in seq if x[1]=='switch')[1:-1].split(', ')[subtipo]]
    while seq[i][0]<'IL_0214':
        _,o,a,_=seq[i]
        assert not o.startswith(('ret','throw','beq','bne','brfalse','brtrue'))
        i=ip[a] if o=='br' else i+1
    assert seq[i][0]=='IL_0214'
    return rid(seq[i+2][2])


def carregar(vm,b,seed):
    for i in range(8):
        vm.mem[b+28+i]=seed+i
    obj={}
    vm.run(672,obj,b)
    return obj


def salvar(vm,obj):
    vm.writes.clear()
    vm.run(673,obj)
    assert len(vm.writes)==8 and all(k==605 for _,_,k in vm.writes)
    return {a:v for a,v,k in vm.writes}


def clone(vm,source,target,excluir):
    # Executa os segmentos do RID 1085 que manipulam as referências de Personality.
    ui={'currentP':source}
    local={2:target,3:source}
    stack=[]
    for at,o,a,s in c[1085]:
        if not ('IL_007B'<=at<'IL_00A2' or excluir and 'IL_01E9'<=at<'IL_01F5'):
            continue
        key=s.split('::')[-1]
        if o=='ldarg.0':
            stack.append(ui)
        elif o.startswith('ldloc.'):
            stack.append(local[int(o[-1])])
        elif o=='ldfld':
            stack.append(stack.pop()[key])
        elif o=='stfld':
            v=stack.pop()
            stack.pop()[key]=v
        elif a==token(654):
            stack.append(vm.run(654,stack.pop()))
        elif a==token(655):
            v=stack.pop()
            vm.run(655,stack.pop(),v)
        else:
            raise AssertionError(at)
    assert not stack
    return salvar(vm,local[3]['Personality'])


for perfil in builds:
    vm=Modelo(perfil)
    for classe,subtipo in [('Player',0),('Coach',0),('Player',1),('Coach',1),('Coach',2)]:
        helper=resolver(classe,subtipo)
        jogador=classe=='Player' and subtipo==0
        assert helper==(786 if jogador else 1178)
        p=4000
        vm.mem[p+440]=8000
        vm.mem[p+204]=9000
        base=vm.run(helper,p)
        assert base==(8000 if jogador else 9000)
        obj=carregar(vm,base,3)
        esperado={base+28+i:3+i for i in range(8)}
        assert salvar(vm,obj)==esperado
        for i,x in enumerate(mapa):
            assert vm.run(int(x['get']),obj)==3+i
            for valor in [0,1,20,255]:
                outro=dict(obj)
                vm.run(int(x['set']),outro,valor)
                assert vm.run(int(x['get']),outro)==valor
                assert salvar(vm,outro)=={**esperado,base+28+i:valor}
    for excluir in (False,True):
        source={'Personality':carregar(vm,1000,1)}
        for b,seed in [(2000,5),(3000,10)]:
            target={'Personality':carregar(vm,b,seed)}
            assert clone(vm,source,target,excluir)=={b+28+i:(seed if excluir else 1)+i for i in range(8)}
            assert vm.run(654,source['Personality'])==b
            assert (source['Personality'] is target['Personality'])==excluir
    # Sem recarregar a origem após a exclusão, o segundo comando reutiliza o primeiro destino.
    source={'Personality':carregar(vm,1000,1)}
    clone(vm,source,{'Personality':carregar(vm,2000,5)},True)
    assert clone(vm,source,{'Personality':carregar(vm,3000,10)},False)=={3028+i:5+i for i in range(8)}
    zero=carregar(vm,0,1)
    assert set(salvar(vm,zero))==set(range(28,36))
print('Personality: 640 alterações, 20 ciclos intactos, 52 validações, 12 sequências de clonagem e 4 bases nulas simuladas.')
