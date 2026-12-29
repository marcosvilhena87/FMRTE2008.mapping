"""Confere os resultados publicados sem o leitor CIL nem o executável."""
import csv
from pathlib import Path
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict

if not __debug__:
    raise RuntimeError('Execute sem -O')


def read(name):
    return list(csv.DictReader(Path(name+'.csv').open(encoding='utf8',newline='')))


types = {r['token'] for r in read('inventario/definicoes')}
assert len(types)==100
assert Counter(r['token'] for r in read('arquitetura/tipos'))==Counter(types)
seen = set()
for i in range(1,8):
    svg = ET.parse(f'arquitetura/diagramas/{i}.svg')
    seen.update(t.text[1:] for t in svg.iter('{http://www.w3.org/2000/svg}title')
                if t.text.startswith('n0x02') and '->' not in t.text)
assert seen==types
deps = read('arquitetura/dependencias')
assert len(deps)==2359
assert all(r['origem'] in types and r['evidencias'] for r in deps)
assert len(read('arquitetura/externos'))==264
assert Counter(r['vinculo'] for r in deps)['herda']==99
assert len(read('arquitetura/escritas'))==2549
assert len(read('arquitetura/usos'))==5543
assert len(read('arquitetura/campos'))==134
# Verificação independente por remoção iterativa de vértices alcançáveis
# nas duas direções, sem usar o fecho do gerador.
for mode,sizes in [('campos',[]),('declarações',[]),('chamadas',[8,19]),('completo',[9,19])]:
    graph,rev = defaultdict(set),defaultdict(set)
    for row in deps:
        a,b,k = row['origem'],row['destino'],row['vinculo']
        if b not in types or a==b or k=='aninhado_em':
            continue
        if mode=='campos' and k!='campo':
            continue
        if mode=='declarações' and k.startswith('IL.'):
            continue
        if mode=='chamadas' and k not in {'IL.call','IL.callvirt','IL.newobj'}:
            continue
        graph[a].add(b)
        rev[b].add(a)

    def walk(g,start):
        reached = {start}
        pending = [start]
        while pending:
            new = g[pending.pop()]-reached
            pending.extend(new)
            reached.update(new)
        return reached

    remaining = types.copy()
    actual = set()
    found = []
    while remaining:
        a = min(remaining)
        part = walk(graph,a)&walk(rev,a)
        remaining -= part
        if len(part)>1:
            found.append(len(part))
            actual.update((a,x,y) for x in part for y in graph[x]&part)
    assert sorted(found)==sizes
    assert actual=={(r['componente'],r['origem'],r['destino'])
                    for r in read('arquitetura/ciclos') if r['grafo']==mode}
print('OK: 100 tipos nos sete diagramas e quatro grafos conferidos.')
