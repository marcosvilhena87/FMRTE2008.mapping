"""Testes estáticos, interpretação CIL parcial e modelos de calendário."""
from datetime import date,timedelta
from pathlib import Path
from tempfile import TemporaryDirectory
from playerinfo import gerar,rows,builds,load,out
from verificar_player import Modelo

m,c=load()
with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(out/f.name).read_bytes(),f
campos=rows('player/info/campos')
assert len(campos)==40 and len(rows('player/info/auditoria'))==160
assert all(len({x[b] for b in builds})==1 for x in campos)
assert len(rows('player/info/metodos'))==138 and len(rows('player/info/cil'))==10112
assert [x[1] for x in c[715][:7]]==['ldarg.0','ldarg.1','stfld','ldarg.0','ldfld','ldc.i4.1','bne.un']
assert c[715][6][2]=='IL_017C' and c[716][3][2]=='IL_01ED'
assert sum(x[1]=='pop' for x in c[716])==40

# Oráculo independente, ordem física do jogador e tamanho em bytes.
layout={'Fitness':(8,2),'MatchEx':(10,2),'Jadeness':(12,2),'HomeRep':(14,2),
        'CurRep':(16,2),'WorldRep':(18,2),'Ca':(20,2),'Pa':(22,2),'Peso':(28,2),
        'Altura':(30,2),'Value':(36,4),'AskValue':(40,4),'Morale':(72,1),
        'PrefMoves':(208,8),'DiaMesNasc':(308,2),'AnoNasc':(310,2),'IntCaps':(327,1),
        'SubCaps':(328,1),'IntGoals':(329,1),'SubGoals':(330,1)}
for b in builds:
    for t,perfil in enumerate(('jogador','híbrido')):
        itens=[x for x in campos if x['perfil']==perfil]
        assert {x['propriedade'] for x in itens}==set(layout)
        usados=set()
        p=5000
        for x in itens:
            d,w=layout[x['propriedade']]
            a=d-t*(292 if d<308 else 236)
            assert a==int(x[b])
            span=set(range(a,a+w))
            assert not usados&span
            usados.update(span)
            for v in ([0,255] if w==1 else [-(1<<(w*8-1)),(1<<(w*8-1))-1]):
                vm=Modelo(b)
                vm.mem[p+a]=v
                obj={'type':t}
                vm.run(715,obj,p)
                assert vm.run(int(x['get']),obj)==v
                vm.run(int(x['set']),obj,7)
                vm.run(716,obj)
                assert len(vm.writes)==20
                assert [(addr,u,k) for addr,u,k in vm.writes if addr!=u]==[(p+a,7,{1:605,2:604,4:603,8:602}[w])]
        assert len(usados)==45


def interpretar(n,*args):
    seq=c[n]
    ips={x[0]:i for i,x in enumerate(seq)}
    local={}
    pilha=[]
    push=pilha.append
    pop=pilha.pop
    ip=0
    for _ in range(6000):
        at,o,a,s=seq[ip]
        ip+=1
        nome=s.split('::')[-1]
        if o.startswith('ldarg.'):
            push(args[int(o[-1])])
        elif o.startswith('ldc.i4'):
            push(int(a or o[-1]))
        elif o.startswith('ldloc.'):
            push(local[int(a or o[-1])])
        elif o.startswith('stloc.'):
            local[int(a or o[-1])]=pop()
        elif o in ('isinst','castclass'):
            assert s=='System.Windows.Forms.TextBox'
        elif o=='ldloca.s':
            push(int(a))
        elif o=='ldstr':
            push(s.strip("'"))
        elif nome=='get_Text':
            push(pop()[0])
        elif nome=='set_Text':
            val=pop()
            pop()[0]=val
        elif nome=='TryParse':
            i=pop()
            txt=pop()
            try:
                val=int(txt)
                ok=-(1<<31)<=val<(1<<31)
            except ValueError:
                ok=False
            local[i]=val if ok else 0
            push(ok)
        elif o=='bgt.s':
            b=pop()
            if pop()>b:
                ip=ips[a]
        elif o=='ldsfld':
            push(next(float(c[1101][i-1][2]) for i,x in enumerate(c[1101]) if x[2]==a))
        elif o=='ldfld':
            assert nome=='chkPlayersPrefMoves'
        elif o=='newarr':
            push([0]*pop())
        elif o=='newobj':
            assert s=='System.Collections.BitArray::.ctor'
            v=pop()
            push([(z>>j)&1 for z in v for j in range(8)] if isinstance(v,bytes) else v)
        elif o=='stelem.i1':
            v=pop()
            i=pop()
            pop()[i]=v
        elif o=='ldlen' or nome in ('get_Length','get_Count'):
            push(len(pop()))
        elif o in ('add','div','rem','mul'):
            b=pop()
            v=pop()
            if o=='add':
                push(v+b)
            elif o=='mul':
                push(v*b)
            elif o=='div':
                push(v//b if n==21 else v/b)
            else:
                push(v%b)
        elif o in ('blt.s','ble.s'):
            b=pop()
            v=pop()
            if v<b or (v==b and o=='ble.s'):
                ip=ips[a]
        elif o in ('brtrue.s','brfalse.s'):
            if bool(pop())==(o=='brtrue.s'):
                ip=ips[a]
        elif o=='br.s':
            ip=ips[a]
        elif o=='conv.u1':
            push(pop()&255)
        elif o=='conv.i4':
            push(int(pop()))
        elif o=='conv.r8':
            push(float(pop()))
        elif nome=='get_Items':
            pass
        elif nome in ('GetItemChecked','get_Item'):
            i=pop()
            push(pop()[i])
        elif nome=='SetItemCheckState':
            v=pop()
            i=pop()
            pop()[i]=v
        elif nome=='BitArrayToByteArray':
            bits=pop()
            push(interpretar(21,pop(),bits))
        elif nome=='ToInt64':
            assert pop()==0
            push(int.from_bytes(bytes(pop()),'little',signed=True))
        elif nome=='GetBytes':
            push(pop().to_bytes(8,'little',signed=True))
        elif nome=='Round':
            push(round(pop()))
        elif o=='ret':
            return pop() if pilha else None
        else:
            raise AssertionError((n,at,o,s))
    raise AssertionError(n)


mov=rows('player/info/movimentos')
assert [x['chave'] for x in mov]==list(map(str,range(4000,4048)))
for i in range(64):
    ui=[0]*48
    v=(1<<i) if i<63 else -(1<<63)
    try:
        interpretar(16,ui,v)
    except IndexError:
        assert i>=48
    else:
        assert i<48 and ui[i] and sum(ui)==1 and interpretar(15,ui)==v
assert interpretar(15,[1]*48)==(1<<48)-1
ui=[0]*48
mascara=0
for x in rows('player/info/presets'):
    v=int(x['mascara'])
    mascara|=v
    interpretar(16,ui,v)
    assert interpretar(15,ui)==mascara
for n,taxa in [(1093,1.45),(1094,1.93)]:
    for v in [-100,-10,0,1,2,10,50,100,1000000]:
        exibido=interpretar(n,v)
        assert exibido==round(v*taxa) and interpretar(n+2,exibido)==v
assert interpretar(1093,10)==14 and interpretar(1093,50)==72
assert interpretar(1093,interpretar(1095,2))==1
assert interpretar(1094,interpretar(1096,1))==2

# Modelo independente da sequência DateTime(Ticks).Year - 1.
assert [x[3].split('::')[-1] for x in c[1097] if x[1]=='call']==['.ctor','AddDays','get_Month','get_Day']
for n,start in [(110,'IL_0754'),(1141,'IL_0146')]:
    i=next(i for i,x in enumerate(c[n]) if x[0]==start)
    assert [x[1] for x in c[n][i:i+9]]==['call','ldloca.s','call','sub','call','ldloca.s','call','ldc.i4.1','sub']
for ano in (1900,1999,2000,2008):
    inicio=date(ano,1,1)
    for d in range((date(ano+1,1,1)-inicio).days):
        assert (inicio+timedelta(days=d)).timetuple().tm_yday-1==d
nasc=date(1987,5,10)
hoje=date(2008,5,9)
idade=(date.min+(hoje-nasc)).year-1
assert idade==21 and hoje.year-nasc.year-1==20
print('Idade calculada na véspera do aniversário:',idade)
print('320 casos de campos, 64 bits, 9 presets acumulados, 18 conversões de ida e volta e 1462 datas.')
for n,lo,hi in [(407,1,20),(408,1,200),(409,-1000,1000),(410,1,10000)]:
    for v in [lo-1,lo,0,hi,hi+1,'abc',2147483648]:
        caixa=[str(v)]
        interpretar(n,None,caixa)
        assert int(caixa[0])==(1 if v in ('abc',2147483648) else min(hi,max(lo,v)))
assert not any(x[2]=='0x0600019B' for n in m if n!=411 for x in c[n])
print('28 casos dos eventos Validated conferidos.')
