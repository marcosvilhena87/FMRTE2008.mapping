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
        # Duas fases com contagens independentes. A segunda tem equipe válida.
        mem[1212]=2
        struct.pack_into('<i',mem,1504,2200)
        struct.pack_into('<i',mem,2252,4000)
        mem[3996]=1
        mem[4021]=73
        struct.pack_into('<I',mem,2996,256)
        mem[2056]=1
        empty={}
        run(305,empty,1000)
        assert not empty.get('FMRTE.GameClasses.League::Standings')
        struct.pack_into('<I',mem,2996,258)
        pair={}
        run(305,pair,1000)
        assert len(pair['FMRTE.GameClasses.League::Standings'])==2
        writes.clear()
        run(306,pair)
        assert len(writes)==14 and max(writes)==3110 and mem[4021]==73
        # Inverter os ponteiros muda a origem, independentemente de L+212.
        struct.pack_into('<ii',mem,1500,2200,2000)
        mem[1212]=0
        other={}
        run(305,other,1000)
        only,=other['FMRTE.GameClasses.League::Standings']
        assert only[pre+'gamesPlayed']==73
        for total in (0,255,256,32767,32768,65535):
            struct.pack_into('<HH',mem,4026,total,total)
            run(326,only,4000)
            for key in ('goalsScored','goalsAllowed'):
                assert only[pre+key]==total%256
                only[pre+key]=1
            run(327,only)
            assert struct.unpack_from('<HH',mem,4026)==((total&0xff00)+1,)*2
        print(v,'OK')
if __name__=='__main__':verify()
