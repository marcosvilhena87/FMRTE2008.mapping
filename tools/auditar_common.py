"""Fase 11.1. Executar na raiz, sem -O. --gerar atualiza as matrizes."""
import csv,sys,io
from collections import defaultdict,Counter
from pathlib import Path
from league import load,token,check_image,numero

def read(path):
    with open(path,encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def emit(name,head,data):
    buf=io.StringIO(newline='')
    w=csv.writer(buf,lineterminator='\n')
    w.writerow(head.split())
    w.writerows(data)
    p=Path('common',name+'.csv')
    if '--gerar' in sys.argv:p.write_bytes(buf.getvalue().encode())
    assert p.read_bytes()==buf.getvalue().encode(),p
    print(name,len(data))

m,c=load()
args=[x for x in sys.argv[1:] if x!='--gerar']
if args:check_image(Path(args[0])/'FMRTE.exe',args[1],c,sorted(m))
defs={x['token']:x for x in read('inventario/metodos.csv')}
allids=set(range(1,1422))
assert set(m)==allids and set(defs)=={token(n) for n in allids}
assert Counter(x['classe'] for x in m.values())=={'CIL':1375,'PInvoke':6,'runtime':40}
sources=defaultdict(set)
for folder in 'inicializacao memoria pesquisa player coach club nation league preferencias interface'.split():
    for p in sorted(Path(folder).rglob('metodos.csv')):
        for r in read(p):
            n=int(r['rid'])
            assert n in allids and r['token']==token(n)
            sources[n].add(str(p))
missing=allids-set(sources)
aux=range(1102,1111)
assert missing==set(aux)-{1106} and 'player/contrato/metodos.csv' in sources[1106]
assert sum(int(m[n]['bytes']) for n in missing)==94
assert sum(len(c[n]) for n in missing)==34
assert sum(map(len,c.values()))==76520
assert all(int(m[n]['instrucoes'])==len(c.get(n,[])) for n in allids)
usage=['Sort por Key via interface','MemberRef em 240 e 399','sem consumidor localizado','sem construção localizada','sete newobj em 283','ValueMember Val','sem chamada direta','DisplayMember Key','sem chamada direta']
emit('metodos','rid token nome assinatura acesso modificadores bytes instrucoes arquivo cobertura uso',
[[n,token(n),m[n]['nome'],*[defs[token(n)][k] for k in ('assinatura','acesso','modificadores')],m[n]['bytes'],len(c[n]),m[n]['arquivo'],'novo' if n in missing else 'contrato',usage[n-1102]] for n in aux])
for n in aux:sources[n].add('common/metodos.csv')
assert set(sources)==allids
emit('cobertura','rid token nome classe bytes instrucoes matrizes',[[n,token(n),m[n]['nome'],m[n]['classe'],m[n]['bytes'],m[n]['instrucoes'],' | '.join(sorted(sources[n]))] for n in sorted(allids)])
def trace(ns):
    return [[n,m[n]['nome'],*t] for n in ns for t in c[n]]
head='rid metodo IL opcode operando simbolo'
emit('instrucoes',head,trace(sorted(missing)))
emit('contexto',head,trace([1106,240,399,283,284]))
refs={x['token']:x['nome'] for x in read('inventario/referencias.csv')}
assert 'IComparer' in refs['0x1B000001'] and 'KeyValuePair' in refs['0x1B000001']
assert [a for a,v in refs.items() if 'SortBy' in v]==['0x1B000009']
uses=[(n,i,o,a,s) for n,v in c.items() if n not in aux for i,o,a,s in v if 'Common+' in s or s.endswith('::Sort') or a in {token(t) for t in aux}]
assert Counter(n for n,*_ in uses)=={240:2,399:2,283:7}
for n in (240,399):
    assert [(i,o,a) for r,i,o,a,s in uses if r==n]==[('IL_0055','newobj','0x0A0001C0'),('IL_005A','callvirt','0x0A0001C1')]
    assert any(s.endswith('::Contains') for _,_,_,s in c[n])
for n,k in [(1102,'Key'),(1104,'Value')]:
    assert [o for i,o,a,s in c[n]]==['call','ldarga.s','call','ldarga.s','call','callvirt','ret']
    assert [s.split('::')[-1] for i,o,a,s in c[n] if s]==['get_Default','get_'+k,'get_'+k,'Compare']
    assert [a for i,o,a,s in c[n] if o=='ldarga.s']==['1','2']
for n in [1103,1105]:
    assert [s for _,_,_,s in c[n] if s]==['System.Object::.ctor']
for n,field in [(1107,'_value'),(1109,'_key')]:
    for r,op in [(n,'ldfld'),(n+1,'stfld')]:
        assert [s.split('::')[-1] for i,o,a,s in c[r] if o==op]==[field]
links=[]
for n,v in c.items():
    for i,o,a,s in v:
        if (n,i,o,a,s) in uses or a in [token(t) for t in (240,283,399)] or s.endswith(('::cmbContrLoanStatus','::cmbContrTransfStatus','::cmbPlayerNation')) or (n in (240,283,399) and o=='ldstr'):
            links.append([n,m[n]['nome'],i,o,a,s])
emit('referencias',head,links)
pairs=[]
for j,(i,o,a,s) in enumerate(c[283]):
    if a==token(1106):
        v=c[283]
        pairs.append([i,v[j-4][1],v[j-3][3].strip("'"),numero(v[j-1])])
assert [r[3] for r in pairs]==[1,4,8,16,0,2,64]
assert ('IL_003A','add','','') in c[284]
emit('estados','IL_transferencia chave_transferencia valor_transferencia IL_emprestimo chave_emprestimo valor_emprestimo soma',[[i,k,x,j,l,y,x+y] for i,_,k,x in pairs[:4] for j,_,l,y in pairs[4:]])
states=read('player/contrato/status.csv')
assert len(states)==256
assert {(int(v['transferencia']),int(v['emprestimo']),int(v['entrada'])) for v in states if v['igual']=='1'}=={(x,y,x+y) for _,_,_,x in pairs[:4] for _,_,_,y in pairs[4:]}
assert [o for i,o,a,s in c[1106] if o.startswith('ldarg')]==['ldarg.0','ldarg.0','ldarg.2','ldarg.0','ldarg.1']
assert [a for i,o,a,s in c[1106] if o=='stfld']==['0x04000439','0x0400043A']
assert [s for i,o,a,s in c[283] if o=='ldstr'][-4:]==["'Val'","'Val'","'Key'","'Key'"]
assert sum(len(c.get(n,[])) for n in allids-missing)==76486
print('11.1 OK')
