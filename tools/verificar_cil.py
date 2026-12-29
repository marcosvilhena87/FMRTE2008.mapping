"""Confere as listagens e matrizes da fase 00.4 sem o executável."""
import csv
from collections import Counter, defaultdict
from pathlib import Path

if not __debug__:
    raise RuntimeError('Execute sem -O')


def read(file):
    with Path(file+'.csv').open(encoding='utf8',newline='') as f:
        rows = list(csv.DictReader(f))
    assert all(None not in r and None not in r.values() for r in rows)
    return rows


def index(file,column):
    rows = read(file)
    result = {r[column]:r for r in rows}
    assert len(result)==len(rows)
    return result


methods = index('inventario/metodos','token')
matrix = index('cil/matriz','metodo')
links = index('cil/vinculos','metodo')
symbols = index('cil/tokens','token')
no_body = index('cil/sem_corpo','metodo')
assert methods.keys()==matrix.keys()==links.keys() and len(methods)==1421
assert set(no_body)=={k for k,v in methods.items() if v['RVA']=='0x0'}
assert Counter(v['classe'] for v in no_body.values())==dict(runtime=40,PInvoke=6)
ops = index('cil/opcodes','opcode')
counts,usage = Counter(),Counter()
code = {}
expected_sites,expected_access = set(),set()
sizes = {'':0,'i8':1,'u8':1,'short':1,'long':4,'f32':4,'f64':8,'i32':4,'i64':8}
for file in sorted(Path('cil/listagens').glob('*.il')):
    for line in file.read_text(encoding='utf8').split('\n'):
        if line.startswith('// 0x'):
            key = line.split()[1]
            assert key not in code and matrix[key]['arquivo']==str(file.relative_to('cil'))
            code[key] = {}
            offset = 0
        if not line.startswith('IL_'):
            continue
        at,op,*args = line.partition(' // ')[0].split()
        assert int(at[3:],16)==offset,(key,at,offset)
        code[key][at] = (op,args)
        counts[op]+=1
        kind = ops[op]['operando']
        offset += 2 if op in {'ldftn','ceq','cgt','cgt.un','volatile.','constrained.','initobj'} else 1
        if kind in sizes:
            offset += sizes[kind]
        elif kind=='switch':
            offset += 4*(1+len(args))
        else:
            token, = args
            assert token in symbols and line.partition(' // ')[2]==symbols[token]['nome']
            usage[token]+=1
            offset += 4
            if op in ('call','callvirt','newobj','ldftn'):
                expected_sites.add((key,op,token,at))
            if kind=='F':
                expected_access.add((token,op,key,at))
        assert offset<=int(matrix[key]['bytes']),(key,at)
        if len(code[key])==int(matrix[key]['instrucoes']):
            assert offset==int(matrix[key]['bytes'])
assert set(code)==methods.keys()-no_body.keys()
assert counts=={k:int(r['ocorrencias']) for k,r in ops.items()}
assert len(counts)==107 and sum(counts.values())==76520
assert all(usage[k]==int(v['usos_IL']) for k,v in symbols.items())


def sites(file,keys):
    result = set()
    for r in read('cil/'+file):
        offsets = r['locais'].split()
        assert len(offsets)==int(r['quantidade'])
        for at in offsets:
            item = tuple(r[k] for k in keys)+(at,)
            assert item not in result
            result.add(item)
    return result


assert expected_sites==sites('chamadas',['origem','opcode','destino'])
assert expected_access==sites('acessos',['campo','opcode','metodo'])
assert {(f,m,at) for f,op,m,at in expected_access if op.startswith('st')}=={
    (r['campo'],r['metodo'],r['IL']) for r in read('arquitetura/escritas')}
data = index('cil/dados','campo')
assert set(index('inventario/campos','token'))<=data.keys()
for col,mode,ops_set in [('produtores','produz',{'stfld','stsfld'}),
                         ('consumidores','consome',{'ldfld','ldsfld'}),
                         ('endereco','endereco',{'ldflda','ldsflda'})]:
    pairs = {(f,m) for f,op,m,_ in expected_access if op in ops_set}
    assert pairs=={(f,m) for f,r in data.items() for m in r[col].split()}
    assert pairs=={(f,m) for m,r in links.items() for f in r[mode].split()}
edges = {(m,t) for m,op,t,_ in expected_sites if op!='ldftn'}
assert edges=={(m,t) for m,r in links.items() for t in r['alvos'].split()}
assert {(m,t) for m,t in edges if t in methods}=={
    (m,t) for t,r in links.items() for m in r['chamadores'].split()}
blocks = defaultdict(list)
for r in read('cil/blocos'):
    blocks[r['metodo']].append(r)
clauses = defaultdict(list)
for r in read('cil/excecoes'):
    clauses[r['metodo']].append(r)
leaves = {(r['metodo'],r['leave']):r for r in read('cil/saidas')}
for m,seq in code.items():
    row = matrix[m]
    end = 'IL_%04X'%int(row['bytes'])
    assert len(seq)==int(row['instrucoes'])
    assert len(blocks[m])==int(row['blocos']) and len(clauses[m])==int(row['clausulas'])
    starts = [b['inicio'] for b in blocks[m]]
    assert starts[0]=='IL_0000' and set(starts)<=seq.keys()
    assert [b['limite'] for b in blocks[m]]==starts[1:]+[end]
    prev = dict(zip(list(seq)[1:]+[end],seq))
    for c in clauses[m]:
        for region in ('try','handler'):
            assert c[region+'_inicio'] in starts and c[region+'_limite'] in starts+[end]
        if c['tipo']=='catch':
            assert symbols[c['token']]['nome']==c['excecao']
    for b in blocks[m]:
        last = b['ultima']
        assert last==prev[b['limite']]
        op,args = seq[last]
        targets = b['sucessores'].split()
        assert op==b['opcode'] and set(targets)<=set(starts)
        if op.startswith('leave'):
            r = leaves[m,last]
            assert [r['destino']]==args
            assert targets==(r['finally'].split()+args)[:1]
        elif op in ('throw','ret'):
            assert not targets
        elif op=='switch':
            assert targets==[v.strip('(),') for v in args]+[b['limite']]
        elif op!='endfinally':
            expected = args[:] if ops[op]['operando'] in ('short','long') else []
            if op not in ('br','br.s'):
                expected.append(b['limite'])
            assert targets==expected
assert len(leaves)==counts['leave']+counts['leave.s']
print('OK: 1.421 métodos, 76.520 instruções, tokens, chamadas, dados, blocos e exceções.')
