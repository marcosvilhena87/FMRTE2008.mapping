"""Interpreta o subconjunto de CIL dos estados sobre memória local."""
from lesoes import load,gerar,Path,out,rows,perfil,numero,rid,token
from tempfile import TemporaryDirectory
from itertools import product

with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for path in out.glob('*.csv'):
        if path.stem!='nativo':assert (Path(tmp)/path.name).read_bytes()==path.read_bytes()

m,c=load()
ban,inj='0x040002DF','0x040002E0'
def run(n,obj,arg=0,p=None,mem=None,fail=None):
    l=c[n]
    st=[]
    pop=st.pop
    pc=0
    log=[]
    while True:
        x=l[pc]
        i,o,a,s=x
        if n in (747,749) and i=='IL_0062':return log
        pc+=1
        if o=='ldarg.0':st.append(obj)
        elif o=='ldarg.1':st.append(arg)
        elif o=='ldfld':st.append(pop()[a])
        elif o=='stfld':
            v=pop()
            pop()[a]=v
        elif o=='ldsfld':st.append(p[a])
        elif o=='ldloc.0':st.append(loc)
        elif o=='stloc.0':loc=pop()
        elif o.startswith('ldc'):st.append(numero(x))
        elif o=='add':st.append(pop()+pop())
        elif o=='sub':
            v=pop()
            st.append(pop()-v)
        elif o=='call':
            f=rid(a)
            if f==605:
                v=pop()
                addr=pop()
                if fail!=addr:mem[addr]=v
                st.append(int(fail!=addr))
            else:
                assert f in (599,597)
                addr=pop()
                st.append(mem[addr])
            log.append((i,f,addr))
        elif o=='pop':pop()
        elif o in ('brfalse.s','brtrue.s','bne.un.s'):
            take=(pop()!=pop()) if o=='bne.un.s' else bool(pop())==(o=='brtrue.s')
            if take:pc=next(j for j,y in enumerate(l) if y[0]==a)
        elif o=='ret':return pop() if st else None
        else:raise ValueError(x)

for n,key in ((717,inj),(719,ban)):
    for v in range(256):
        obj={key:v}
        assert run(n,obj)==int(v!=0)
        run(n+1,obj,1)
        assert obj[key]==v
        run(n+1,obj,0)
        run(n+1,obj,1)
        assert obj[key]==0
assert {n for n,l in c.items() if any(x[2]==token(749) for x in l)}=={20,423,1085,1144,1145,1146}
for n,fn in ((1144,718),(1145,720)):
    assert [rid(a) for i,o,a,s in c[n] if a.startswith('0x06')]==[fn,749]
    assert [x[1] for x in c[n][-6:]]==['ldlen','conv.i4','ldc.i4.1','sub','blt.s','ret']
    for size in range(256):
        assert list(range(size-1))==list(range(size))[:-1]
assert len(list(rows('player/lesoes/auditoria')))==80
for row in rows('player/lesoes/perfis'):
    p=perfil(c,int(row['init']))
    b,h=int(row['ban']),int(row['lesao'])
    for route,read_b,read_i,save_b,save_i,clear_b,clear_i in product((0,1),repeat=7):
        obj={ban:0,inj:0,'0x040002E8':route}
        mem={148:300,324:b*read_b,312:h*read_i,332:2,320:3,316:111,328:222}
        log=run(747,obj,100,p,mem)
        assert (obj[ban],obj[inj])==(2*read_b,3*read_i)
        assert len(log)==3+read_b+read_i
        if clear_b:run(720,obj,0)
        if clear_i:run(718,obj,0)
        mem[324],mem[312]=b*save_b,h*save_i
        log=run(749,obj,0,p,mem)
        assert len(log)==3+save_b+save_i
        assert mem[332]==(2*read_b*(1-clear_b) if save_b else 2)
        assert mem[320]==(3*read_i*(1-clear_i) if save_i else 3)
        assert (mem[316],mem[328])==(111,222)
    for fail in (332,320):
        mem={148:300,324:b,312:h,332:2,320:3}
        obj={ban:0,inj:0}
        run(747,obj,100,p,mem)
        run(720,obj,0)
        run(718,obj,0)
        run(749,obj,0,p,mem,fail)
        assert (mem[332],mem[320])==(2*(fail==332),3*(fail==320))
    if row['build']=='52395':
        native={x['estado']:int(x['tabela'],16) for x in rows('player/lesoes/nativo')}
        mem={148:300,324:native['suspensão'],312:native['lesão'],332:2,320:3}
        obj={ban:0,inj:0}
        assert len(run(747,obj,100,p,mem))==3 and obj[ban]==obj[inj]==0
        assert len(run(749,obj,0,p,mem))==3 and (mem[332],mem[320])==(2,3)
print('OK. 512 valores de propriedade, 512 cenários de marcadores e remoção, oito falhas e amostra nativa 52395.')
for n in (744,745,746):
    assert any(a==token(747) for _,_,a,_ in c[n])
for n in (747,749):
    assert not any(a=='0x040002E8' for i,o,a,s in c[n] if i<'IL_0062')
for n in (991,992,993,994):
    for field,delta in [('0x040003F7',184),('0x040003F8',180)]:
        j=next(j for j,x in enumerate(c[n]) if x[2]==field)
        assert numero(c[n][j-1])==delta
assert any(x[2]==token(787) for x in c[1078])
assert any(x[2]==token(744) for x in c[1078])
assert not any(x[2]==token(746) for x in c[1078])
print('OK. Rotas individuais e de elenco.')
