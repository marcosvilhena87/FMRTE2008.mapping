"""Execução parcial do CIL sobre memória sintética, sem processo externo."""
from league import *
from tempfile import TemporaryDirectory

def verify():
    m,c=load()
    with TemporaryDirectory() as d:
        gerar(Path(d))
        for p in Path(d).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes(),p
    for k,v in enumerate(versoes):
        init=selecao(c,293,k)
        assert init==291
        fields={s:numero(c[init][j-1]) for j,(i,o,a,s) in enumerate(c[init]) if o=='stsfld'}
        ops=[x for x in rows('league/operacoes') if x['build']==str(v)]
        assert len(ops)==41 and len({(x['rid'],x['IL']) for x in ops})==41
        for x in ops:
            assert next(t[2] for t in c[int(x['rid'])] if t[0]==x['IL'])==token(int(x['funcao']))
        mem=bytearray(5000)
        writes=[]
        def run(n,obj,arg=None):
            code=c[n]
            pc=0
            loc={}
            st=[]
            pop=st.pop
            push=st.append
            for _ in range(10000):
                i,o,a,s=code[pc]
                pc+=1
                if o=='ldarg.0':push(obj)
                elif o=='ldarg.1':push(arg)
                elif o.startswith('ldc.i4'):push(-1 if o=="ldc.i4.m1" else numero(code[pc-1]))
                elif o.startswith('stloc.'):loc[o[-1]]=pop()
                elif o.startswith('ldloc.'):push(loc[o[-1]])
                elif o=='ldsfld':push(fields[s])
                elif o=='ldfld':push(pop()[s])
                elif o=='stfld':
                    val=pop()
                    pop()[s]=val
                elif o=='newarr':push([None]*pop())
                elif o=='ldlen':push(len(pop()))
                elif o=='stelem.ref':
                    val,j=pop(),pop()
                    pop()[j]=val
                elif o=='ldelem.ref':
                    j=pop()
                    push(pop()[j])
                elif o=='newobj' and a==token(325):
                    row={}
                    run(325,row,pop())
                    push(row)
                elif o=='conv.u1':push(pop()&255)
                elif o=='conv.i4':pass
                elif o=='pop':pop()
                elif o in ('add','mul','sub','ble.s','blt.s','bne.un.s','br.s'):
                    if o!='br.s':
                        y,x=pop(),pop()
                        if o in ('add','mul','sub'):
                            push({'add':x+y,'mul':x*y,'sub':x-y}[o])
                            continue
                        if not {'ble.s':x<=y,'blt.s':x<y,'bne.un.s':x!=y}[o]:continue
                    pc=next(j for j,t in enumerate(code) if t[0]==a)
                elif s=='System.Object::.ctor':pop()
                elif o in ('call','callvirt'):
                    r=rid(a)
                    if r==326:
                        p=pop()
                        run(r,pop(),p)
                    elif r==327:run(r,pop())
                    elif r==289:push(3)
                    elif r in (597,598,599):push(struct.unpack_from({597:'B',598:'<h',599:'<i'}[r],mem,pop())[0])
                    else:
                        assert r in (604,605)
                        val,p=pop(),pop()
                        writes.append(p)
                        if p!=3022:struct.pack_into('B' if r==605 else '<h',mem,p,val)
                        push(0 if p==3022 else 2 if r==604 else 1)
                elif o=='ret':
                    assert len(st)==int(n==297)
                    return pop() if st else None
                else:raise AssertionError((n,i,o))
            raise AssertionError('limite de instruções')
        fields['FMRTE.GameClasses.Leagues::_leaguesListPtr']=100
        struct.pack_into('<3i',mem,100,11,22,33)
        assert [run(297,x) for x in (11,22,33,44)]==[0,1,-1,-1]
        for p,val in [(1208,1500),(1500,2000),(2052,3000)]:struct.pack_into('<i',mem,p,val)
        league={}
        run(305,league,1000)
        run(306,league)
        assert not writes and not league.get('FMRTE.GameClasses.League::Standings')
        mem[2996]=2
        mem[3004]=255
        struct.pack_into('<HHh',mem,3026,300,511,-1)
        run(305,league,1000)
        a,b=league['FMRTE.GameClasses.League::Standings']
        pre='FMRTE.GameClasses.Standing::'
        assert [a[pre+x] for x in ('position','goalsScored','goalsAllowed','totalPts')]==[0,44,255,-1]
        assert b[pre+'pointer']==3080
        a[pre+'goalsScored']=50
        a[pre+'gamesWon']=10
        b[pre+'gamesDraws']=9
        run(306,league)
        assert writes==[p+x for p in (3000,3080) for x in (21,22,24,23,28,26,30)]
        assert struct.unpack_from('<HHh',mem,3026)==(306,511,-1)
        assert mem[3022]==0 and mem[3103]==9 and mem[3101]==0
        print(v,'OK')
if __name__=='__main__':verify()
