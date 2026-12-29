"""Executa o subconjunto CIL dos RIDs 368, 363 e 364 sobre memória sintética."""
from emprestimo import gerar,load,rid,tag,Path,out,versoes,numero,rows
from tempfile import TemporaryDirectory
from datetime import date,timedelta

_,c=load()
def executar(n,arg,obj,buf,log,falha=-1):
    l=c[n]
    pc=0
    stack=[]
    pop=stack.pop
    push=stack.append
    loc=0
    while True:
        i,o,a,s=l[pc]
        pc+=1
        if o=='ldarg.0':push(arg if n==368 else obj)
        elif o=='ldarg.1':push(arg)
        elif o=='starg.s':arg=pop()
        elif o=='ldloc.0':push(loc)
        elif o=='stloc.0':loc=pop()
        elif o.startswith('ldc.i4'):push(numero(l[pc-1]))
        elif o=='ldsfld':
            j=next(j for j,x in enumerate(c[365]) if x[2]==a)
            push(numero(c[365][j-1]))
        elif o=='ldfld':push(pop()[a])
        elif o=='stfld':
            val=pop()
            pop()[a]=val
        elif o=='add':push(pop()+pop())
        elif o=='pop':pop()
        elif o=='call':
            f=rid(a)
            if f in (598,599,603,604):
                w=2 if f in (598,604) else 4
                write=f>=603
                if write:val=pop()
                p=pop()
                log.append((i,p,w))
                if write:
                    if p!=falha:buf[p:p+w]=val.to_bytes(w,'little',signed=True)
                    push(0 if p==falha else w)
                else:push(int.from_bytes(buf[p:p+w],'little',signed=True))
            elif '::set_' in s:
                val=pop()
                pop()[c[f][2][2]]=val
            elif '::get_' in s:push(pop()[c[f][1][2]])
            else:raise AssertionError(f)
        elif o.startswith(('brfalse','bne.un')):
            if (not pop() if o.startswith('brfalse') else pop()!=pop()):
                pc=next(j for j,x in enumerate(l) if x[0]==a)
        elif o=='ret':return pop() if stack else None
        else:raise AssertionError(o)

with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for name in ('cil','vinculos','auditoria','metodos'):
        assert (Path(tmp)/(name+'.csv')).read_bytes()==(out/(name+'.csv')).read_bytes()
P,R,L=100,600,800
audit=list(rows('player/emprestimo/auditoria'))
assert len(audit)==68
for v in versoes:
    b=bytearray(1024)
    def put(p,x,w=4):b[p:p+w]=x.to_bytes(w,'little',signed=True)
    for root,ptr,t,expected in [(0,0,0,0),(R,0,0,0),(R,L,tag-1,0),(R,L,tag+1,0),(R,L,tag,L)]:
        put(P+396,root)
        put(R+4,ptr)
        put(L,t)
        log=[]
        assert executar(368,P,{},b,log)==expected
        assert [p for i,p,w in log]==[P+396,root+4]+([L] if ptr else [])
    obj={}
    assert executar(363,0,obj,b,[])==0
    for d in (4,8,16,24,26,32,34,56):put(L+d,100+d,2 if 24<=d<=34 else 4)
    assert executar(363,L,obj,b,log)==1
    assert obj['0x0400017E']==156
    for d in (16,24,26,32,34,56):put(L+d,-1,2 if 24<=d<=34 else 4)
    before=b[:]
    executar(364,None,obj,b,log)
    ref=[x for x in audit if x['build']==str(v)]
    assert [(i,w) for i,p,w in log]==[(x['IL'],int(x['bytes'])) for x in ref]
    assert [p for i,p,w in log[3:]]==[L+d for d in (8,4,16,56,34,32,26,24,16,34,32,26,24,56)]
    for p in range(len(b)):
        if p-L not in {*range(16,20),*range(24,28),*range(32,36),*range(56,60)}:assert b[p]==before[p]
    for d in (16,24,26,32,34,56):
        w=2 if 24<=d<=34 else 4
        assert int.from_bytes(b[L+d:L+d+w],'little')==100+d
        tmp=before[:]
        trace=[]
        executar(364,None,obj,tmp,trace,L+d)
        assert len(trace)==6 and tmp[L+d:L+d+w]==before[L+d:L+d+w]
        tmp[L+d:L+d+w]=b[L+d:L+d+w]
        assert tmp==b
for n in (279,281):
    branch=[rid(a) for i,o,a,s in c[n] if i>=('IL_03F8' if n==279 else 'IL_0288') and a.startswith('0x06')]
    assert [branch.count(f) for f in range(1093,1097)]==[2,2,0,0]
for x in (0,1,59,365):
    assert (date(2008,1,1)+timedelta(days=x)).timetuple().tm_yday-1==x
print('OK. 20 resoluções, 4 cargas nulas, 4 ciclos completos, 24 falhas de escrita, conversores e datas.')
