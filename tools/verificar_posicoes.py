"""Provas de caracterização do original, inclusive a inversão de dois destinos."""
from tempfile import TemporaryDirectory
from posicoes import Path,gerar,out,load,rows,token,builds
from verificar_player import Modelo

m,c=load()
with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(out/f.name).read_bytes(),f
mapa=rows('player/posicoes/mapa')
audit=rows('player/posicoes/auditoria')
events=rows('player/posicoes/eventos')
buttons=rows('player/posicoes/botoes')
assert len(audit)==200 and len(mapa)==25 and len(events)==90 and len(buttons)==28
assert len(rows('player/posicoes/cil'))==8622
assert all(len(c[n])==int(m[n]['instrucoes']) for n in range(790,846))
assert {i for i in m if any(x[2]==token(845) for x in c[i])}=={395,749}
assert {i for i in m if any(x[2]==token(749) for x in c[i])}=={20,423,1085,1144,1145,1146}
assert [int(x['leitura']) for x in mapa]==list(range(28,53))
assert sum(x['delta']!='0' for x in audit)==16
assert all(len({x[f] for x in mapa})==25 for f in ('controle','label','propriedade','token_campo','gravacao'))
for x in mapa:
    assert x['controle']=='txtPlayer'+x['propriedade']
    assert x['campo'].lower()=='_'+x['propriedade'].lower()
    assert sorted(int(e['rid']) for e in events if e['controle']==x['controle'])==[374,375,376]
    assert [y[1] for y in c[int(x['get'])]]==['ldarg.0','ldfld','ret']
    assert [y[1] for y in c[int(x['set'])]]==['ldarg.0','ldarg.1','stfld','ret']
assert [x[3] for x in c[376] if x[1]=='ldstr']==["'20'","'1'","'1'"]
assert [x[2] for x in c[377] if x[1]=='ldc.i4.s']==['10','15','20']
assert not any(y[1]=="ldarg.1" for y in c[844])
assert sum(y[2]==token(605) for y in c[845])==25
assert all(y[2]!=token(648) for n in [*range(370,396),*range(790,846)] for y in c[n])

# O oráculo usa o campo de origem, não o destino extraído pelo gerador.
def destino(d):
    return {48:49,49:48}.get(d,d)


def gravar(vm,obj):
    vm.writes.clear()
    vm.run(845,obj)
    assert len(vm.writes)==25
    assert {a-base for a,v,k in vm.writes if k==605}==set(range(28,53))
    return {a-base:v for a,v,k in vm.writes}


atalhos=[[50,34],[33,47],[33,48],[33,49],[32,44],[32,45],[32,46],[35,51],
         [35,52],[31,43],[38,40],[37,42],[30,41],[29],[28]]
por_nome={x['propriedade']:x for x in mapa}
p,base=5000,9000
for index,perfil in enumerate(builds):
    for tipo,helper in enumerate((785,784)):
        vm=Modelo(perfil)
        vm.mem[p+(200 if index==0 else 204)-292*tipo]=base
        assert vm.run(helper,p)==base
        antes={d:(d-28)%20+1 for d in range(28,53)}
        antes.update({48:5,49:17})
        vm.mem.update({base+d:v for d,v in antes.items()})
        obj={'pointer':base}
        vm.run(844,obj)
        esperado={destino(d):v for d,v in antes.items()}
        assert gravar(vm,obj)==esperado==gravar(vm,obj)
        for x in mapa:
            d=int(x['leitura'])
            assert vm.run(int(x['get']),obj)==antes[d]
            for valor in (0,1,20,255):
                outro=dict(obj)
                vm.run(int(x['set']),outro,valor)
                assert vm.run(int(x['get']),outro)==valor
                assert gravar(vm,outro)=={**esperado,destino(d):valor}
        for n,lista in enumerate(atalhos,379):
            outro=dict(obj)
            controles=[x for x in buttons if int(x['rid'])==n]
            assert [int(x['leitura']) for x in controles]==lista
            for x in controles:
                vm.run(int(por_nome[x['propriedade']]['set']),outro,int(x['valor']))
            assert gravar(vm,outro)=={**esperado,**{destino(d):20 for d in lista}}
        vm.mem.update({base+d:v for d,v in esperado.items()})
        novo={'pointer':base}
        vm.run(844,novo)
        assert gravar(vm,novo)==antes
        attrs={'pointer':base}
        vm.run(958,attrs)
        vm.writes.clear()
        vm.run(959,attrs)
        assert len(vm.writes)==54 and all(a-base>52 for a,v,k in vm.writes)

vm=Modelo('v800')
for centro in range(1,21):
    for direita in range(1,21):
        vm.mem.update({base+48:centro,base+49:direita})
        obj={'pointer':base}
        vm.run(844,obj)
        depois=gravar(vm,obj)
        assert (depois[48],depois[49])==(direita,centro)
print('800 atribuições, 120 atalhos, 400 pares MAC/MAD, 8 sequências de gravação e recarga.')


def validar(n,box):
    seq=c[n]
    jump={x[0]:i for i,x in enumerate(seq)}
    stack=[]
    push=stack.append
    pop=stack.pop
    ip=0
    local=0
    for _ in range(90):
        at,op,a,s=seq[ip]
        ip+=1
        nome=s.split('::')[-1]
        if op=='ldarg.1':
            push(box)
        elif op=='ldarg.0':
            push('this')
        elif op in ('isinst','castclass'):
            assert s=='System.Windows.Forms.TextBox'
        elif op.startswith('ldc.i4'):
            push(int(a or op[-1]))
        elif op=='ldstr':
            push(s.strip("'"))
        elif op=='stloc.0':
            local=pop()
        elif op=='ldloc.0':
            push(local)
        elif op=='ldloca.s':
            push(int(a))
        elif op=='br.s':
            ip=jump[a]
        elif op=='brfalse.s':
            if not pop():
                ip=jump[a]
        elif op in ('ble.s','bgt.s'):
            b=pop()
            v=pop()
            if (v<=b)==(op=='ble.s'):
                ip=jump[a]
        elif nome=='get_Text':
            push(pop()[0])
        elif nome=='TryParse':
            assert pop()==0
            try:
                local=int(pop())
                push(-(1<<31)<=local<(1<<31))
            except ValueError:
                push(False)
        elif nome.startswith('get_'):
            push(nome[4:])
        elif nome in ('set_ForeColor','set_Text'):
            val=pop()
            pop()[int(nome=='set_ForeColor')]=val
        elif nome=='colorizeTextBox':
            assert a==token(377)
            validar(377,pop())
            pop()
        elif op=='ret':
            assert not stack
            return
        else:
            raise AssertionError((n,at))
    raise AssertionError(n)


for v in [*range(-1,22),255,'abc',2147483648]:
    box=[str(v),None]
    validar(376,box)
    esperado=1 if v in ('abc',2147483648) else max(1,min(20,v))
    assert int(box[0])==esperado
    assert box[1]==['DarkGray','Gray','DarkBlue','Blue'][(esperado-1)//5]
print('26 casos de validação e cores.')
