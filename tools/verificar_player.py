"""Executa somente instruções selecionadas com memória fictícia e chamadas substituídas."""
from pathlib import Path
from tempfile import TemporaryDirectory
from collections import Counter
from player import gerar, load, rid, rows, perfis

m,c=load()


class Modelo:
    def __init__(self,perfil):
        self.static={x['token']:int(x[perfil]) for x in rows('player/perfis')}
        self.mem={}
        self.writes=[]
        self.saves=[]
        self.contract=True

    def run(self,n,*args):
        seq=c[n]
        jumps={x[0]:i for i,x in enumerate(seq)}
        local={}
        stack=[]
        push=stack.append
        pop=stack.pop
        ip=0
        for _ in range(600):
            at,o,a,s=seq[ip]
            ip+=1
            key=s.split('::')[-1]
            if o.startswith('ldarg.'):
                push(args[int(o[-1])])
            elif o.startswith('ldc.i4'):
                push(int(a or o[-1]))
            elif o=='ldnull':
                push(None)
            elif o=='ldsfld':
                push(1 if key=='_playersListPtr' else self.static[a])
            elif o=='ldfld':
                push(pop().get(key,0))
            elif o=='stfld':
                v=pop()
                pop()[key]=v
            elif o.startswith('ldloc.'):
                push(local[int(a or o[-1])])
            elif o.startswith('stloc.'):
                local[int(a or o[-1])]=pop()
            elif o in ('add','sub'):
                b=pop()
                push(pop()+(b if o=='add' else -b))
            elif o=='pop':
                pop()
            elif o.startswith('bne.un'):
                if pop()!=pop():
                    ip=jumps[a]
            elif o.startswith(('brtrue','brfalse')):
                if bool(pop())==o.startswith('brtrue'):
                    ip=jumps[a]
            elif o=='br.s':
                ip=jumps[a]
            elif o=='newobj':
                k=rid(a)
                argc={714:2,843:2,957:2,653:1,354:0,362:0,1319:2}[k]
                push((k,tuple(reversed([pop() for _ in range(argc)]))))
            elif o in ('call','callvirt'):
                if s=='System.Object::.ctor':
                    pop()
                    continue
                k=rid(a)
                if k in (597,598,599,601):
                    addr=pop()
                    push(self.mem.get(addr,addr))
                elif 602<=k<=605:
                    val=pop()
                    self.writes.append((pop(),val,k))
                    push(False)
                elif k in (761,762,763,786,1178):
                    push(self.run(k,pop()))
                elif k in (367,368,1181):
                    push(pop())
                elif k==356:
                    pop()
                    pop()
                    push(self.contract)
                elif k in (673,716,845,959,357):
                    self.saves.append(pop()[0])
                elif k==771:
                    push(str(pop()))
                elif k in (736,738,740):
                    val=pop()
                    self.run(k,pop(),val)
                elif k==747:
                    info=pop()
                    ptr=pop()
                    self.run(k,pop(),ptr,info)
                else:
                    raise AssertionError((n,at,s))
            elif o=='ret':
                assert len(stack)<=1
                return pop() if stack else None
            else:
                raise AssertionError((n,at,o))
        raise AssertionError(n)


with TemporaryDirectory() as tmp:
    scope=gerar(Path(tmp))
    for f in Path(tmp).glob('*.csv'):
        assert f.read_bytes()==(Path('player')/f.name).read_bytes(),f
assert len(scope)==393 and sum(len(c[n]) for n in scope)==10174
assert all(len(c[n])==int(m[n]['instrucoes']) for n in scope)
assert len(rows('player/propriedades'))==14 and len(rows('player/campos'))==20
assert Counter(x['sentido'] for x in rows('player/memoria'))=={'ler':204,'gravar':155}
assert all(x['proximo_opcode']=='pop' for x in rows('player/memoria') if x['sentido']=='gravar')
assert len(rows("player/vinculos"))==102 and all(x["token"] for x in rows("player/vinculos"))
assert len(rows("player/clonagem"))==15
assert len(rows("player/pares"))==149 and len(rows("player/perfis"))==172
p=10000
for idx,perfil in enumerate(perfis):
    for ctor,arg in [(744,0),(745,0),(745,1),(746,1)]:
        for valid in (False,True):
            for contract in (False,True):
                vm=Modelo(perfil)
                vm.contract=contract
                vm.mem[p+48]=500
                vm.mem[524]=[22720460,22881020,22976660,22976660][idx] if valid else 0
                vm.mem[512]=vm.mem[524]-60
                vm.mem.update({532:7,520:9})
                obj={}
                vm.run(ctor,obj,p,arg)
                hybrid=ctor==746
                partial=ctor==745
                assert obj['type']==hybrid and obj['Information'][0]==714
                assert obj['playerID']==p+(20 if hybrid else 256)
                assert obj['nationPointer']==p+(80 if hybrid else 316)
                assert ('Relations' in obj)==(not partial)
                if not partial:
                    assert obj['Relations'][1]==tuple(p+(208 if hybrid else 444)+d for d in (4,8))
                assert bool(obj.get('Loan'))==(contract and not hybrid and not partial)
                assert bool(obj.get('Contract'))==(contract and not partial)
                assert vm.run(717,obj)==vm.run(719,obj)==valid
                vm.run(718,obj,True)
                vm.run(720,obj,True)
                assert obj.get('_isInjured',0)==9*valid and obj.get('_isBaned',0)==7*valid
                vm.run(718,obj,False)
                vm.run(720,obj,False)
                vm.run(749,obj)
                assert vm.writes==([(532,0,605),(520,0,605)] if valid else [])+[
                    (p+d,vm.mem.get(p+d-(236 if hybrid else 0),p+d-(236 if hybrid else 0)),603) for d in (280,284,288,316)]
                assert vm.saves==([714] if partial else [653,714,843,957]+
                    ([362] if contract and not hybrid else [])+([354] if contract else []))
    for ler,salvar,total,tipo in [(844,845,25,0),(958,959,54,0),(672,673,8,0),
                                  (715,716,20,0),(715,716,20,1)]:
        vm=Modelo(perfil)
        vm.mem={p+48:5,p+49:17}
        obj={'pointer':p,'type':tipo}
        vm.run(ler,obj,p)
        vm.run(salvar,obj)
        assert len(vm.writes)==total
        alterados=[(a-p,v) for a,v,k in vm.writes if v!=vm.mem.get(a,a)]
        assert alterados==([(48,17),(49,5)] if ler==844 else []),(ler,alterados)
print('64 cenários de Player e 20 percursos de componentes nas quatro builds conferidos.')
