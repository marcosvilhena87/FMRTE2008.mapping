"""Verifica a Fase 04.2 por simulação local, sem acessar processos."""
from collections import Counter
from tempfile import TemporaryDirectory
from atributos import gerar,rows,load,out,Path,token,builds,numero
from verificar_player import Modelo

m,c=load()
with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(out/f.name).read_bytes(),f
mapa=rows('player/atributos/mapa')
assert len(mapa)==54 and len(rows('player/atributos/auditoria'))==432
assert Counter(x['grupo'] for x in mapa)=={'físico':11,'técnico':14,'mental':18,'goleiro':11}
assert all(len(set(x[k] for x in mapa))==54 for k in ('get','set','token_campo','token_offset','controle','label'))
eventos=rows('player/atributos/eventos')
for x in mapa:
    assert x['controle']=='txtPlayer'+x['propriedade']
    assert x['campo'].lower()=='_'+x['propriedade'].lower()
    assert x['pt']==x['en'] and x['pt']
    assert sorted(int(e['rid']) for e in eventos if e['controle']==x['controle'])==[1115,1116,1117]
    i=next(i for i,y in enumerate(c[1133]) if y[0]==x['IL1133'])
    assert c[1133][i-1][3].strip("'")==x['propriedade']
    assert c[1133][i-6][3].endswith('::'+x['controle'])
    g,w=int(x['get']),int(x['set'])
    assert [y[1] for y in c[g]]==['ldarg.0','ldfld','ldsfld','callvirt','div','conv.u1','ret']
    assert [y[1] for y in c[w]]==['ldarg.0','ldarg.1','ldsfld','callvirt','mul','conv.u1','stfld','ret']
    assert c[g][3][2]==c[w][3][2]==token(648)
    assert c[g][2][2]==c[w][2][2]
    assert len({x[b] for b in builds})==1


def acessor(n,mult,campo,arg=None):
    pilha=[]
    for _,op,a,s in c[n]:
        if op=='ldarg.0':
            pilha.append(campo)
        elif op=='ldarg.1':
            pilha.append(arg)
        elif op=='ldfld':
            pilha.append(pilha.pop()[a])
        elif op=='ldsfld':
            pilha.append(mult)
        elif op=='callvirt':
            assert a==token(648)
        elif op in ('mul','div'):
            k=pilha.pop()
            v=pilha.pop()
            pilha.append(v*k if op=='mul' else v//k)
        elif op=='conv.u1':
            pilha[-1]&=255
        elif op=='stfld':
            v=pilha.pop()
            pilha.pop()[a]=v
        elif op=='ret':
            return pilha.pop() if pilha else None
        else:
            raise AssertionError(op)


for x in mapa:
    key=x['token_campo']
    g,w=int(x['get']),int(x['set'])
    for mult in (1,5):
        for v in range(256):
            obj={key:v}
            valor=acessor(g,mult,obj)
            assert valor==v//mult and obj[key]==v
            acessor(w,mult,obj,valor)
            assert obj[key]==v-v%mult
            acessor(w,mult,obj,v)
            assert obj[key]==(v*mult)%256
    try:
        acessor(g,0,{key:1})
    except ZeroDivisionError:
        pass
    else:
        raise AssertionError(g)

for i,b in enumerate(builds):
    offsets={int(x[b]) for x in mapa}
    assert offsets==set(range(53,108))-{70}
    for tipo,n in enumerate((785,784)):
        p=5000
        base=9000
        vm=Modelo(b)
        delta=(200 if i==0 else 204)-292*tipo
        vm.mem[p+delta]=base
        assert vm.run(n,p)==base
        vm.mem.update({base+d:d for d in offsets})
        obj={'pointer':base}
        vm.run(958,obj)
        vm.run(959,obj)
        assert sorted(vm.writes)==[(base+d,d,605) for d in sorted(offsets)]
        for x in mapa:
            d=int(x[b])
            assert obj[x['campo']]==d
            alterado=dict(obj)
            alterado[x['campo']]=17
            vm.writes.clear()
            vm.run(959,alterado)
            assert sorted(vm.writes)==[(base+k,17 if k==d else k,605) for k in sorted(offsets)]

for n in (1123,1125,1126,1127,1128,1129,1130):
    assert c[n][-2][2]==token(1124)
    assert [numero(c[n][i-2]) for i,x in enumerate(c[n]) if x[2]==token(1121)] in (
        [100,20],[80,16],[70,14],[60,12],[50,10],[25,5],[5,1])
assert not any(x[2] in (token(716),token(749),token(959)) for x in c[1124])
assert [n for n in sorted(m) if any(x[2]==token(959) for x in c[n])]==[749,1134]
assert sum(x[2]==token(605) for x in c[959])==54
print('432 alterações isoladas, 8 ciclos sem edição e 27.648 combinações de atributo, byte e escala.')


def tela(n,mult,box):
    seq=c[n]
    jump={x[0]:i for i,x in enumerate(seq)}
    stack=[]
    push=stack.append
    pop=stack.pop
    local={}
    ip=0
    for _ in range(120):
        item=seq[ip]
        _,op,a,s=item
        ip+=1
        nome=s.split('::')[-1]
        if op=='ldarg.1':
            push(box)
        elif op=='ldarg.0':
            push('this')
        elif op in ('isinst','castclass','box'):
            pass
        elif op=='ldsfld':
            push(mult)
        elif op.startswith('ldc.i4'):
            push(numero(item))
        elif op=='ldstr':
            push(s.strip("'"))
        elif op.startswith('stloc.'):
            local[int(op[-1])]=pop()
        elif op.startswith('ldloc.'):
            push(local[int(op[-1])])
        elif op=='ldloca.s':
            push(int(a))
        elif op=='mul':
            push(pop()*pop())
        elif op=='br.s':
            ip=jump[a]
        elif op=='brfalse.s':
            if not pop():
                ip=jump[a]
        elif op in ('bne.un.s','ble.s','bgt.s'):
            b=pop()
            v=pop()
            if {'bne.un.s':v!=b,'ble.s':v<=b,'bgt.s':v>b}[op]:
                ip=jump[a]
        elif nome=='get_AttributesRangeMultiplier':
            assert a==token(648)
        elif nome=='get_Text':
            push(pop()[0])
        elif nome=='TryParse':
            i=pop()
            try:
                val=int(pop())
                ok=-(1<<31)<=val<(1<<31)
            except ValueError:
                val=0
                ok=False
            local[i]=val if ok else 0
            push(ok)
        elif nome=='Concat':
            push(str(pop()))
        elif nome.startswith('get_'):
            push(nome[4:])
        elif nome in ('set_ForeColor','set_Text'):
            val=pop()
            pop()[int(nome=='set_ForeColor')]=val
        elif nome=='colorizeTextBox':
            tela(1119,mult,pop())
            pop()
        elif op=='ret':
            assert not stack
            return
        else:
            raise AssertionError(item)
    raise AssertionError(n)


for mult,lim in [(1,100),(5,20),(2,20)]:
    for v in [-1,0,*range(1,102),255,'abc',2147483648]:
        box=[str(v),None]
        tela(1117,mult,box)
        esperado=1 if v in ('abc',2147483648) else max(1,min(lim,v))
        assert int(box[0])==esperado
        assert box[1]==['DarkGray','Gray','DarkBlue','Blue'][(esperado-1)//(lim//4)]
for x in rows('player/atributos/presets'):
    n=int(x['rid'])
    for mlt in (1,5):
        seq=c[n]
        ip=0
        saida=[]
        while ip<len(seq):
            at,op,a,s=seq[ip]
            if op=='bne.un.s' and mlt!=1 or op=='br.s':
                ip=next(i for i,y in enumerate(seq) if y[0]==a)
                continue
            if a==token(1121):
                saida.append(numero(seq[ip-2]))
            ip+=1
        assert saida==[int(x['m'+str(mlt)])]
        assert saida[0]*mlt==int(x['m1'])
print('318 validações de texto e cor, 14 ramos de predefinição.')
