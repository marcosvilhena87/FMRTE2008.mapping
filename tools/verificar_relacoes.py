"""Confere o CIL, os seletores e as escritas em registros artificiais."""
from relacoes import gerar,out,Path,load,rows,rid,token,numero,seletor,versoes
from tempfile import TemporaryDirectory
from collections import Counter

with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    assert {p.name:p.read_bytes() for p in out.glob('*.csv')}=={p.name:p.read_bytes() for p in Path(tmp).glob('*.csv')}
_,c=load()
def callers(n):
    return {j for j,l in c.items() if any(a==token(n) for i,o,a,s in l)}
assert callers(1319)=={747,1232} and callers(1330)=={1320}
assert not callers(1321) and not callers(1318)
assert callers(1332)=={1321,557} and callers(1329)=={550,551,552}
assert [o for i,o,a,s in c[1085] if a=='0x040002E7']==['ldfld','stfld']
assert all('::Relations' not in s for n in (749,1233) for i,o,a,s in c[n])
assert [rid(a) for i,o,a,s in c[557] if a.startswith('0x06')]==[555,1325,554,1323,556,1327,1332]
assert [(i,o) for n,l in c.items() for i,o,a,s in l if a=='0x040004FE']==[('IL_0035','stsfld')]*4
assert [x[1] for x in c[1319][3:5]]==['ldc.i4','bge.s'] and numero(c[1319][3])==200
assert next(x[1] for x in c[1320] if x[0]=='IL_000E')=='newarr'
assert next(x[1] for x in c[1320] if x[0]=='IL_0032')=='ldc.i4.8'
sel=seletor(c[553])
pairs=[(3,1),(3,2),(1,3),(1,4),(2,70),(0,0),(2,9),(0,0)]
assert [(int(x['type1_554']),int(x['type3_555'])) for x in rows('player/relacoes/tipos')]==pairs
normal={p:k for k,p in enumerate(pairs) if p!=(0,0)}
for t in range(256):
    for u in range(256):
        for nat in range(2 if t==4 else 1):
            expected=(4 if nat else 5) if t==4 and u in (25,72) else normal.get((t,u),7)
            assert sel(t,u,nat)[0]==expected

def executar(n,buf,base,obj,fail=None):
    stack=[]
    pop=stack.pop
    for i,o,a,s in c[n]:
        if o=='ldarg.0':stack.append(obj)
        elif o=='ldarg.1':stack.append(base)
        elif o.startswith('ldc'):stack.append(numero((i,o,a,s)))
        elif o=='add':stack.append(pop()+pop())
        elif o=='ldfld':stack.append(pop()[a])
        elif o=='stfld':
            val=pop()
            pop()[a]=val
        elif o=='call':
            f=rid(a)
            width={599:4,597:1,603:4,605:1}[f]
            if f in (603,605):
                val=pop()
                p=pop()
                if p!=fail:buf[p:p+width]=val.to_bytes(width,'little',signed=width==4)
                stack.append(0 if p==fail else width)
            else:
                p=pop()
                stack.append(int.from_bytes(buf[p:p+width],'little',signed=width==4))
        elif o=='pop':pop()
        elif o=='ret':assert not stack
        else:raise ValueError(o)

audit=list(rows('player/relacoes/auditoria'))
assert Counter(x['sentido'] for x in audit)=={'R':84,'W':48}
for v,marker in zip(versoes,[22606716,22767268,22848852,22848868]):
    assert any(x['build']==str(v) and int(x['OffsetNation'])==marker for x in rows('player/relacoes/perfis'))
    for rota,delta in [('jogador',444),('híbrido via Player',208),('técnico',208)]:
        grupo=[x for x in audit if x['build']==str(v) and x['rota']==rota]
        assert [x['endereço'] for x in grupo]==['P+'+str(delta),'H+8','H+4']+['E+4','E+6','E+7','E+0']*2
        for k in range(256):
            buf=bytearray([170]*24)
            buf[13]=k
            obj={}
            executar(1331,buf,8,obj)
            assert obj['0x040005AA']==8 and obj['0x040005AE']==-1431655766
            obj.update({'0x040005AB':3,'0x040005AC':2,'0x040005AD':100,'0x040005AE':123})
            original=buf[:]
            executar(1332,buf,8,obj)
            assert buf==bytes([170]*8+[123,0,0,0,3,k,2,100]+[170]*8)
            if k==0:
                for d,w in ((0,4),(4,1),(6,1),(7,1)):
                    parcial=original[:]
                    executar(1332,parcial,8,obj,8+d)
                    ref=buf[:]
                    ref[8+d:8+d+w]=original[8+d:8+d+w]
                    assert parcial==ref
print('OK. 65.792 decisões de tipo, 3.072 ciclos e 48 falhas simuladas.')
# Limites do construtor e da conversão de texto, sem executar WinForms.
assert c[1319][4][2]=='IL_001D'
for count,expected in [(-1,'newarr inválido'),(0,0),(1,1),(199,199),(200,None),(201,None)]:
    actual=None if count>=numero(c[1319][3]) else ('newarr inválido' if count<0 else len(range(count)))
    assert actual==expected
assert not any(x[2]==token(1329) for x in c[548]+c[557])
assert not any(x[2]==token(559) for x in c[557])
assert any(x[1]=='ldc.i4.s' and x[2]=='100' for x in c[559])
for txt,validado,direto in [('',1,0),('x',1,0),('-1',1,0),('0',1,0),('1',1,1),('100',100,100),('101',100,101),('255',100,255),('256',100,0)]:
    try:v=int(txt)
    except ValueError:v=0
    assert (max(1,min(100,v)),v if 0<=v<=255 else 0)==(validado,direto)
print('OK. Seis limites de contagem e nove cenários de intensidade.')
