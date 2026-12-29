"""Valida os CSVs publicados sem precisar do executável."""
import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path

if not __debug__:
    raise RuntimeError('Execute sem -O para habilitar as verificações.')
root = Path(sys.argv[1] if len(sys.argv)>1 else 'inventario')


def read(file):
    with (root/(file+'.csv')).open(encoding='utf8', newline='') as stream:
        return list(csv.DictReader(stream))


def index(file, table, count):
    rows = read(file)
    assert len(rows)==count, file
    expected = {f'0x{table:02X}{i:06X}' for i in range(1,count+1)}
    result = {r['token']:r for r in rows}
    assert set(result)==expected, file
    return result


types = index('definicoes',2,100)
fields = index('campos',4,1554)
methods = index('metodos',6,1421)
props = index('propriedades',23,301)
events = index('eventos',20,8)
generic = index('genericos',42,4)
parameters = index('parametros',8,1280)
refs = {r['token']:r for r in read('referencias')}
all_tokens = types | fields | methods | props | events | generic | refs
assert len(refs)==287
links = defaultdict(set)
rows = read('relacoes')
for r in rows:
    src,role,dst = r.values()
    assert src in all_tokens and dst in all_tokens
    links[src,role].add(dst)
assert len(rows)==sum(map(len,links.values()))==5314
for key,item in (fields | methods | props | events).items():
    assert item['titular'] in types
    assert links[key,'declarado_em']=={item['titular']}
    assert item['assinatura'] and item['acesso']
    if key not in events:
        assert bytes.fromhex(item['blob'])
base = read('tipos')
assert len(base)==100
for row in base:
    key = row['TypeDef']
    assert types[key]['nome'].endswith(row['nome'])
    for prefix,group,table in [('Field',fields,4),('MethodDef',methods,6)]:
        first = int(row[prefix+'_inicio'] or 0)
        size = int(row[prefix+'_quantidade'])
        assert {k for k,v in group.items() if v['titular']==key} == {
            f'0x{table:02X}{rid:06X}' for rid in range(first,first+size)}
for p in parameters.values():
    assert p['metodo'] in methods
counts = Counter()
for key,item in (props | events).items():
    pairs = dict(pair.split('=') for pair in item['acessores'].split())
    if key in events:
        assert set(pairs)=={'add','remove'}
    else:
        assert set(pairs) in ({'get'},{'get','set'})
    for role,method in pairs.items():
        m = methods[method]
        assert links[key,role]=={method}
        assert item['titular']==m['titular']
        assert role+'='+m['acesso'] in item['acesso'].split()
        assert m['tipo_ou_base']==(item['tipo_ou_base'] if role=='get' else 'void')
        counts[role]+=1
assert counts==dict(get=301,set=280,add=8,remove=8)
native = {r['metodo'] for r in read('importacoes')}
runtime = {k for k,v in methods.items() if int(v['implFlags'],16)&3==3}
assert len(native)==6 and len(runtime)==40
assert native|runtime=={k for k,v in methods.items() if v['RVA']=='0x0'}
print('OK: 3.384 definições, 597 acessores, 5.314 relações e intervalos da fase 00.1.')
