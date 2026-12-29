"""Testes locais dos trechos de leitura, troca e escrita da identidade."""
from identidade import gerar,Path,out,load,rows,offsets,numero,rid,token,versoes
from tempfile import TemporaryDirectory
from collections import Counter
from itertools import product

with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for path in out.glob('*.csv'):
        if path.stem!='nativo':assert (Path(tmp)/path.name).read_bytes()==path.read_bytes()

_,c=load()
def run(n,start,end,obj,p,mem,arg=0,fail=None):
    l=c[n]
    pc=next(j for j,x in enumerate(l) if x[0]==start)
    stack=[]
    pop=stack.pop
    while True:
        x=l[pc]
        i,o,a,s=x
        if i==end:return
        pc+=1
        if o=='ldarg.0':stack.append(arg if n in (761,762,763,771) else obj)
        elif o=='ldarg.1':stack.append(arg)
        elif o=='ldfld':stack.append(pop()[a])
        elif o=='ldsfld':stack.append(p[a])
        elif o=='stfld':
            v=pop()
            pop()[a]=v
        elif o=='stloc.0':loc=pop()
        elif o=='ldloc.0':stack.append(loc)
        elif o=='stloc.1':loc1=pop()
        elif o=='ldloc.1':stack.append(loc1)
        elif o.startswith('ldc'):stack.append(numero(x))
        elif o=='ldstr':stack.append('')
        elif o=='add':stack.append(pop()+pop())
        elif o=='call':
            f=rid(a)
            if f==599:stack.append(mem[pop()])
            elif f==603:
                v=pop()
                addr=pop()
                if addr!=fail:mem[addr]=v
                stack.append(0 if addr==fail else 4)
            elif f in (761,762,763,771):stack.append(run(f,'IL_0000',None,obj,p,mem,pop()))
            elif f in (736,738,740):
                v=pop()
                pop()[c[f][2][2]]=v
            elif f==594:stack.append(texto(mem[pop()]))
            else:raise ValueError(f)
        elif o=='brfalse.s':
            if not pop():pc=next(j for j,x in enumerate(l) if x[0]==a)
        elif o=='bne.un.s':
            if pop()!=pop():pc=next(j for j,x in enumerate(l) if x[0]==a)
        elif o=='br.s':pc=next(j for j,x in enumerate(l) if x[0]==a)
        elif o=='pop':pop()
        elif o=='ret':return pop() if stack else None
        else:raise ValueError((n,i,o))

def texto(raw):
    # Modelo do RID 594. O estado de zero anterior atravessa blocos.
    data=bytearray()
    zero=False
    for j in range(0,len(raw),32):
        for x in raw[j:j+32]:
            if zero and x==0:return data.decode('utf-16-le',errors='replace')
            data.append(x)
            zero=x==0
    raise ValueError('amostra sem terminador')

def encoded(s):return s.encode('utf-16-le')+bytes(2)
for s in ('José','João','Łukasz','Dvořák','A'*16,'B'*33):
    assert texto(encoded(s))==s
assert texto(encoded('AĀna'))=='A'
assert texto(encoded('李'))=='李�'
assert texto(encoded('Иван'))=='Иван�'
assert texto(encoded(''))=='�'
assert Counter(x['sentido'] for x in rows('player/identidade/auditoria'))=={'R':68,'W':48}
assert not any(a==token(724) for l in c.values() for _,_,a,_ in l)
for k in range(4):
    p={a:d for a,(d,_,_) in offsets(c,k).items()}
    p[c[761][0][2]]=1
    for hybrid in (0,1):
        P=1000
        obj={'0x040002E8':hybrid,'0x040002D9':P}
        ds=[44,48,52,80] if hybrid else [280,284,288,316]
        mem={P+256:884,P+20:332}
        for d,N in zip(ds,[2000,3000,0,555]):mem[P+d]=N
        for N,s in [(2000,'João'),(3000,'Silva'),(4000,'José')]:
            mem[N+36]=N+100
            mem[N+108]=N+200
            mem[N+200]=encoded(s)
        run(747,'IL_0074','IL_0086',obj,p,mem,P)
        run(747,'IL_01AD',None,obj,p,mem,P)
        assert obj['0x040002DE']==(332 if hybrid else 884)
        assert [obj['0x040002D'+ch] for ch in 'BCD']==['João','Silva','']
        assert obj['0x040002D8']==555
        obj['0x040002D5']=4000
        run(748,'IL_0000',None,obj,p,mem)
        assert obj['0x040002DB']=='José' and texto(mem[2200])=='João'
        dest=[P+d for d in (280,284,288,316)]
        for failed in [None]+dest:
            m=mem.copy()
            run(749,'IL_00D4',None,obj,p,m,fail=failed)
            ref=mem.copy()
            for a,v in zip(dest,[4000,3000,0,555]):
                if a!=failed:ref[a]=v
            assert m==ref
            if hybrid:assert m[P+44]==2000
        assert run(771,'IL_0000',None,obj,p,mem,36)==''
for n,fn in [(416,726),(417,728),(418,730)]:
    assert [rid(a) for i,o,a,s in c[n] if i in ('IL_004C','IL_0057')]==[fn,748]
assert [x[2] for x in c[1085] if x[1]=='switch'][0].startswith('(IL_016D, IL_018A, IL_019B,')
for flags in product((0,1),repeat=3):
    work=[1,2,3,4]
    for d in (10,20):
        for j,g in enumerate((0,0,1,2)):
            if flags[g]:work[j]=d+j
        assert work==[d+j if flags[g] else j+1 for j,g in enumerate((0,0,1,2))]
print('OK. 8 rotas Player, 32 falhas simuladas, 11 textos, 8 configurações de clonagem.')
for k in range(4):
    p={a:d for a,(d,_,_) in offsets(c,k).items()}
    obj={'0x04000562':1000}
    mem={1020:919,1044:1,1048:2,1052:3,1080:4}
    run(1232,'IL_024A','IL_02A4',obj,p,mem,1000)
    obj['0x0400056F']=9
    run(1233,'IL_0039','IL_0099',obj,p,mem)
    assert mem=={1020:919,1044:9,1048:2,1052:3,1080:4}
assert len(list(rows('player/identidade/cadeias')))==108
print('OK. Quatro ciclos Coach e 108 etapas de resolução.')
