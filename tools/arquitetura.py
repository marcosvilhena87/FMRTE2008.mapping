"""Gera mapas por tipo, dependências e componentes fortemente conexos."""
import csv
from collections import defaultdict, Counter
from pathlib import Path

folder = Path('arquitetura')


def read(file):
    with Path(file+'.csv').open(encoding='utf8',newline='') as f:
        return list(csv.DictReader(f))


def write(file,header,rows):
    with (folder/(file+'.csv')).open('w',encoding='utf8',newline='') as f:
        w = csv.writer(f,lineterminator='\n')
        w.writerow(header.split())
        w.writerows(rows)


def index(file):
    return {r['token']:r for r in read('inventario/'+file)}


types = index('definicoes')
refs = index('referencias')
fields = index('campos')
methods = index('metodos')
members = fields | methods | index('propriedades') | index('eventos')
links = read('inventario/relacoes')
uses = read('arquitetura/usos')
stores = defaultdict(list)
for row in read('arquitetura/escritas'):
    stores[row['campo']].append(row)
names = {k:v['nome'] for k,v in (types|refs).items()}
roles = {}
groups = {
    'Aplicação':'01 05 06 07 08 09 0A 1B 1C 1D 46 64',
    'Controles':'02 03 04 0B 0C 0D 0E 0F 10 17 18 21 22 23 24 3D 42 43 44 45',
    'Configuração':'19 1A 28 29 2A 2B 2C',
    'Pessoas':'14 15 16 2D 2E 2F 30 31 32 3C 47 48 49 4A 4B',
    'Instituições':'11 12 13 1E 1F 20 35 36 37 38 39 3A 3B',
    'Suporte':'33 34 3E 3F 40 41',
    'Memória':'25 26 27 '+' '.join(f'{i:02X}' for i in range(76,100))
}
for group,ids in groups.items():
    for rid in ids.split():
        key = '0x020000'+rid
        assert key not in roles
        roles[key] = group
assert roles.keys()==types.keys()
tasks = """Módulo CLI|Base dos controles de edição|Movimentos preferidos|Rótulo interativo|Opções|Recursos|Janela de carregamento|Janela principal|Callback de carregamento|Callback de progresso
Atributos da comissão|Filiações de clubes|Classificação da liga|Dados da comissão|Contratos na interface|Estado de transferência|Acesso às ligas|Liga|Linha da classificação|Contrato
Empréstimo|Acesso aos contratos|Posições na interface|Informações pessoais|Modo de serialização|Serialização XML|Janela de busca|Categoria de busca|Entrada do programa|Acesso às nações
Nação|Dados nacionais|Controle de uma relação|Categoria de relação|Categoria usada na interface|Dados de clube na interface|Coordenação da varredura|Callback de progresso|Callback de conclusão|Localização
Idioma|Configuração global|Moeda|Configuração serializável|Personalidade|Informações do jogador|Jogador|Acesso aos jogadores|Posições|Atributos de jogador
Versão do jogo|Seleção de versão|Acesso aos clubes|Acesso às equipes|Finanças do clube|Clube|Conjunto de filiações|Filiação|Estádio|Carregamento da lista de jogadores
Central de clonagem|Utilitários comuns|Comparação por chave|Comparação por valor|Par de valores|Atributos na interface|Elenco na interface|Conjunto de relações na interface|Dados nacionais na interface|Preferências de aplicação
Acesso às pessoas|Técnico|Atributos do técnico|Conjunto de relações|Relação|Varredura regular|Callback de progresso|Callback de conclusão|Callback de cancelamento|Varredura irregular
Callback de progresso|Callback de conclusão|Callback de cancelamento|Controle de congelamento|Estrutura de registros|Registro em memória|Categoria de dado|Argumentos de progresso|Argumentos de conclusão|Argumentos de cancelamento
Leitor de processo|Interoperabilidade nativa|Direitos de acesso|União de processador|Informações da região|Informações do sistema|Estado da memória|Tipo de memória|Proteção da memória|Detalhes do compilador""".replace('\n','|').split('|')
assert len(tasks)==100
spec = defaultdict(set)
for src,role,dst in map(dict.values,links):
    if src.startswith('0x1B'):
        spec[src].add(dst)


def resolve(dst):
    if dst in spec:
        for part in sorted(spec[dst]):
            yield from resolve(part)
    else:
        yield dst


def assembly(dst):
    if dst in spec:
        return ";".join(sorted({assembly(part) for part in resolve(dst)}))
    if dst in types:
        return 'FMRTE'
    while dst.startswith('0x01'):
        dst = refs[dst]['escopo_ou_blob']
    return names[dst]


deps = defaultdict(set)
interfaces = defaultdict(list)
associations = []
for src,role,dst in map(dict.values,links):
    if role=='implementa':
        interfaces[src].append(names[dst])
    if role in ('herda','implementa','aninhado_em'):
        deps[src,dst,role].add(src)
    elif role=='tipo' and src in members:
        holder = members[src]['titular']
        kind = {'04':'campo','06':'assinatura','17':'propriedade','14':'evento'}[src[2:4]]
        deps[holder,dst,kind].add(src)
        if src in fields and dst in types:
            item = fields[src]
            ops = stores[src]
            construct = [x for x in ops if x['anterior']=='newobj' and
                         methods.get(x['token_anterior'],{}).get('titular')==dst and
                         methods[x['metodo']]['titular']==holder]
            receive = [x for x in ops if x['anterior'].startswith('ldarg') and
                       not x['anterior'].startswith('ldarga') and
                       not (x['anterior']=='ldarg.0' and 'static' not in methods[x['metodo']]['modificadores'])]
            receive.extend(x for x in ops if x["anterior"]=="ldfld" and
                           fields[x["token_anterior"]]["titular"]!=holder and
                           fields[x["token_anterior"]]["tipo_ou_base"]==item["tipo_ou_base"])
            if 'static' in item['modificadores']:
                status = 'estático'
            elif item['tipo_ou_base'].startswith(('valuetype '+names[dst],)) and '[]' not in item['tipo_ou_base']:
                status = 'valor incorporado'
            elif types[dst]['tipo_ou_base']=='System.MulticastDelegate':
                status = 'delegado'
            elif '[]' in item['tipo_ou_base'] or '<' in item['tipo_ou_base']:
                status = 'elemento de contêiner'
            elif construct and receive:
                status = 'misto'
            elif construct:
                status = 'composição provável'
            elif receive:
                status = 'agregação possível'
            else:
                status = 'associação'
            evidence = ';'.join(x['metodo']+'@'+x['IL'] for x in construct+receive)
            associations.append((holder,src,item['nome'],dst,status,len(ops),evidence))
for u in uses:
    src = methods[u['metodo']]['titular']
    for dst in resolve(u['tipo']):
        deps[src,dst,'IL.'+u['opcode']].add(u['metodo'])
for r in read('inventario/importacoes'):
    src = methods[r['metodo']]['titular']
    dst = r['modulo']
    names[dst] = r['biblioteca']
    deps[src,dst,'importa'].add(r['metodo'])
write('campos','origem campo nome destino classificacao escritas indicios',sorted(associations))
write('dependencias','origem destino nome_destino biblioteca vinculo evidencias',[
    (a,b,names[b],names[b] if k=='importa' else assembly(b),k,' '.join(sorted(v)))
    for (a,b,k),v in sorted(deps.items())])
counts = Counter((v['titular'],k[2:4]) for k,v in members.items())
write('tipos','token nome grupo papel base interfaces titular campos metodos propriedades eventos',[
    (k,names[k],roles[k],tasks[i],v['tipo_ou_base'],';'.join(interfaces[k]),v['titular'],
     *(counts[k,c] for c in ('04','06','17','14'))) for i,(k,v) in enumerate(types.items())])
print(Counter(x[4] for x in associations))
print(len(deps),len({(a,b) for a,b,k in deps if b in types and a!=b}))

# Fecho transitivo em 100 vértices. Duas classes ficam no mesmo
# componente se cada uma puder alcançar a outra.
components = []
for mode in ('campos','declarações','chamadas','completo'):
    graph = {k:set() for k in types}
    for a,b,k in deps:
        if b not in types or a==b or k=='aninhado_em':
            continue
        if mode=='campos' and k!='campo':
            continue
        if mode=='declarações' and k.startswith('IL.'):
            continue
        if mode=='chamadas' and k not in ('IL.call','IL.callvirt','IL.newobj'):
            continue
        graph[a].add(b)
    reach = {a:bs.copy() for a,bs in graph.items()}
    for mid in graph:
        for a in graph:
            if mid in reach[a]:
                reach[a].update(reach[mid])
    seen = set()
    groups_found = []
    for a in types:
        if a in seen or a not in reach[a]:
            continue
        part = sorted(b for b in reach[a] if a in reach[b])
        assert len(part)>1
        groups_found.append(part)
        seen.update(part)
        for b in part:
            for c in sorted(graph[b].intersection(part)):
                components.append((mode,a,len(part),b,c,'sim' if b in graph[c] else 'não'))
    print(mode,sum(map(len,graph.values())),[' '.join(k[-2:] for k in part) for part in groups_found])
write('ciclos','grafo componente tamanho origem destino reciproco',components)

# Os desenhos são projeções do catálogo. A matriz mantém os vínculos entre grupos.
import json
import subprocess
diagrams = folder/'diagramas'
diagrams.mkdir(exist_ok=True)


def draw(file,ids,edges):
    lines = ['digraph G {','graph [rankdir=LR, bgcolor="#f8fafc", pad=.25, nodesep=.24, ranksep=.52, pack=14];',
             'node [shape=box, style="rounded,filled", fontname="DejaVu Sans", fontsize=11, margin=".14,.09", color="#94a3b8"];',
             'edge [fontname="DejaVu Sans", fontsize=9, color="#475569"];']
    for k in sorted(ids):
        name = names[k].split('+')[-1].split('.')[-1].split('{')[0]
        if k in types:
            detail = f"{counts[k,'04']} campos · {counts[k,'06']} métodos"
            label = k[-2:]+'   '+name+'\n'+detail
            color = '#dbeafe' if types[k]['titular'] else '#ffffff'
        else:
            label = name if not k.startswith('0x1B') else 'IComparer<KeyValuePair<…>>'
            color = '#d1fae5'
        lines.append(f'n{k} [label={json.dumps(label,ensure_ascii=False)}, fillcolor="{color}"];')
    for a,b,style in sorted(edges):
        lines.append(f'n{a} -> n{b} [{style}];')
    lines.append('}')
    subprocess.run(['dot','-Tsvg','-o',str(diagrams/(file+'.svg'))],
                   input='\n'.join(lines),text=True,check=True)


styles = {'herda':'arrowhead=empty, color="#1e40af"',
          'implementa':'arrowhead=empty, style=dashed, color="#047857"',
          'aninhado_em':'arrowhead=odot, style=dotted'}
for i,(group,rids) in enumerate(groups.items(),1):
    local = {k for k in types if roles[k]==group}
    nodes = local.copy()
    edges = set()
    for a,b,k in deps:
        if a in local and k in styles and names[b]!='System.Object':
            nodes.add(b)
            edges.add((a,b,styles[k]))
    for a,field,label,b,status,*_ in associations:
        if a not in local or a==b or status=="estático":
            continue
        nodes.add(b)
        tail = {'composição provável':'diamond','valor incorporado':'diamond',
                'agregação possível':'odiamond'}.get(status,'none')
        edges.add((a,b,f'dir=both, arrowtail={tail}, arrowhead=vee, color="#9f4c13", label="{label}"'))
    draw(str(i),nodes,edges)


def qualified(k):
    parent = refs[k]['escopo_ou_blob']
    return (qualified(parent)+'+' if parent.startswith('0x01') else '')+names[k]


write('externos','token tipo assembly origens',[
    (k,qualified(k),assembly(k),' '.join(sorted({a for a,b,_ in deps if b==k})))
    for k in refs if k.startswith('0x01')])
