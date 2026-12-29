"""Subconjunto do CIL para indexação e pesquisa. Strings sintéticas ASCII."""
from consolidar_coach import *
from tempfile import TemporaryDirectory
from itertools import product
from ast import literal_eval
def read(n):return table('consolidacao/'+n)
with TemporaryDirectory() as d:
    gerar(Path(d))
    for f in Path(d).glob('*.csv'):assert f.read_bytes()==(out/f.name).read_bytes()
m,c=load()
def run(n,static,mem,arg=None):
    code=c[n]
    targets={x[0]:j for j,x in enumerate(code)}
    local={}
    stack=[]
    pop=stack.pop
    push=stack.append
    pc=0
    for step in range(10000):
        i,o,a,s=code[pc]
        pc+=1
        if o=='ldarg.0':push(arg)
        elif o=='ldsfld':push(static[a])
        elif o=='stsfld':static[a]=pop()
        elif o.startswith('ldloc.'):push(local[int(a or o[-1])])
        elif o.startswith('stloc.'):local[int(a or o[-1])]=pop()
        elif o.startswith('ldc.i4'):push(-1 if o.endswith('m1') else int(a or o[-1]))
        elif o=='ldstr':push(literal_eval(s))
        elif o=='newarr':push([None]*pop())
        elif o.startswith('stelem'):
            z,j,v=pop(),pop(),pop()
            v[j]=z
        elif o=='ldelem.ref':
            j=pop()
            push(pop()[j])
        elif o=='ldlen':push(len(pop()))
        elif o in ('conv.i4','box'):pass
        elif o=='pop':pop()
        elif o in ('add','sub','mul'):
            y,x=pop(),pop()
            push({'add':x+y,'sub':x-y,'mul':x*y}[o])
        elif o in ('br.s','br'):pc=targets[a]
        elif o.startswith(('brtrue','brfalse')):
            if bool(pop())==o.startswith('brtrue'):pc=targets[a]
        elif o.startswith(('beq','bne','blt')):
            y,x=pop(),pop()
            if {'beq':x==y,'bne':x!=y,'blt':x<y}[o[:3]]:pc=targets[a]
        elif o=='newobj':
            if 'KeyValuePair' in s:
                value=pop()
                push((pop(),value))
            else:push([])
        elif o in ('call','callvirt'):
            func=s.split('::')[-1]
            if func in ('Start','Stop'):pop()
            elif func=='Clear':pop().clear()
            elif func=='read32BitsValue':push(mem[pop()])
            elif func=='get_Count':push(len(pop()))
            elif func=='get_Item':
                j=pop()
                push(pop()[j])
            elif func=='Add':
                z,v=pop(),pop()
                v.append(z)
                if 'ArrayList' in s:push(len(v)-1)
            elif func=='Split':
                sep=pop()
                push(pop().split(chr(sep[0])))
            elif func=='StartsWith':
                assert pop()==3
                y,x=pop(),pop()
                push(x.lower().startswith(y.lower()))
            elif func=='Concat':
                if n==1184:push(''.join(pop()))
                else:
                    z,y,x=pop(),pop(),pop()
                    push(x+y+z)
            elif func=='op_Inequality':push(pop()!=pop())
            elif a in [token(j) for j in (1182,1186,1190,1191)]:push(mem[pop(),a])
            else:raise ValueError(s)
        elif o=='ret':
            assert len(stack)==(n!=1176)
            return pop() if stack else None
        else:raise ValueError((n,i,o))
    raise AssertionError('limite')
cases=0
for build in table('builds'):
    v=build['build']
    markers=[int(build[x]) for x in ('comum','hibrido','humano')]+[999]
    st={x['token']:int(x['valor']) for x in table('constantes') if x['build']==v}
    st['0x040004F5']=100
    st['0x040004F7']=[]
    for size in range(6):
        for vector in product(range(4),repeat=size):
            mem={}
            st['0x040004F6']=size
            for j,t in enumerate(vector):
                mem[100+4*j]=1000+8*j
                mem[1000+8*j]=markers[t]
                assert run(1177,st,mem,j)==(t if t<3 else -1)
            run(1176,st,mem)
            assert st['0x040004F7']==[j for j,t in enumerate(vector[:-1]) if t<3]
            cases+=1
    st['0x040004F7']=[2,5]
    mem={(j,token(n)):value for j,names in [(2,(71,'Rui','Silva','Ruca')),(5,(71,'Leo','Sousa',''))] for n,value in zip((1182,1186,1190,1191),names)}
    assert run(1184,st,mem,71)[0][0]==2 and len(run(1184,st,mem,71))==1
    assert run(1184,st,mem,999)==[]
    for text,want in [('ru',[2]),('Ruc',[2]),('sou',[5]),('le so',[5]),('sil ru',[]),('ru s si',[2,2]),('ru  si',[2,2]),('ru ',[2]),('x',[])]:
        assert [x[0] for x in run(1185,st,mem,text)]==want,text
    assert len([x for x in read('cruzamento') if x['build']==v])==85
    for t in '012':
        data=[x for x in read('controles') if x['build']==v and x['tipo']==t]
        assert Counter(x['validador'] for x in data)=={'189':15,'210':25,**({'248':6} if t=='2' else {})}
        assert set(int(x['delta']) for x in data if x['base']=='T')==set(range(28,68))
        assert {int(x['delta']) for x in data if x['base']=='P'}==(set(range(-32,-26)) if t=='2' else set())
assert cases==5460
assert len(read('funcional'))==216 and len(read('controles'))==504
assert Counter(x['resultado'] for x in read('compartilhamento'))=={'coincide':116,'bases distintas':20,'escrita distinta':16}
assert Counter(int(x['desvio']) for x in read('nativo'))=={0:10,8:5}
assert all(not x['IL1233'] for x in read('nativo') if x['tipo']=='1')
assert len({x['funcao_R'] for x in read('nativo')})==len({x['funcao_W'] for x in read('nativo')})==5
assert len([x for x in read('cobertura') if x['fase05']=='1'])==398
print('OK. 5460 vetores, 44 buscas, 504 campos de interface e 216 linhas funcionais.')
extra={int(x['RID']) for x in read('complemento')}
assert {int(n) for x in read('funcional') for n in x['RIDs'].split()}-extra<={int(x['rid']) for x in table('metodos')}
assert {x['id'] for x in read('achados')}=={j for x in read('funcional') for j in x['achados'].split()}
for row in read('achados'):
    assert None not in row
    for ref in row['RID_IL'].split():
        n,il=ref.split('/')
        assert 'IL_'+il in [x[0] for x in c[int(n)]],ref
