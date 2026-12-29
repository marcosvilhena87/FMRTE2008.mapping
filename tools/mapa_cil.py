"""Fase 00.4. Análise estática específica da imagem original, sem carregar o CLR."""
import csv
import hashlib
import sys
from collections import Counter, defaultdict
from pathlib import Path

if not __debug__:
    raise RuntimeError('Execute sem -O')
image = Path(sys.argv[1])
if hashlib.sha256(image.read_bytes()).hexdigest() != 'e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07':
    raise ValueError('Imagem divergente')
sys.path.insert(0, str(Path(sys.argv[2]).resolve()))
from tools.cil import CILReader, OPS

out = Path('cil')
(out/'listagens').mkdir(parents=True,exist_ok=True)


def save(name,header,rows):
    with (out/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
        writer = csv.writer(f,lineterminator='\n')
        writer.writerow(header.split())
        writer.writerows(rows)


def read(name,key='token'):
    with Path('inventario',name+'.csv').open(encoding='utf8',newline='') as f:
        return {r[key]:r for r in csv.DictReader(f)}


def tok(n):
    return f'0x{n:08X}' if n else ''


def il(n):
    return f'IL_{n:04X}'


class Reader(CILReader):
    """Retém o token de catch enquanto o leitor resolve os nomes de exceção."""
    capturing = False

    def _sections(self,*args):
        self.capturing = True
        try:
            return super()._sections(*args)
        finally:
            self.capturing = False

    def _token(self,value,kind):
        result = super()._token(value,kind)
        if self.capturing:
            self.catches.append(tok(value))
        return result


reader = Reader.from_file(image)
t = reader.tables
methods = read('metodos')
fields = read('campos')
types = read('definicoes')
refs = read('referencias')
native = read('importacoes','metodo')
names = {k:v['nome'] for k,v in (types|refs).items()}
symbols = {}
usage = Counter()


def resolve(n):
    key = tok(n)
    if key in symbols:
        return key
    row = t.resolve_token(n)
    parent = sig = ''
    if n>>24==112:
        kind,label = 'UserString',repr(row)
    else:
        kind = row.table
        if key in methods or key in fields:
            entry = methods[key] if key in methods else fields[key]
            parent = entry['titular']
            label = names[parent]+'::'+entry['nome']
            sig = entry['assinatura']
        elif key in names:
            label = names[key]
            if kind=='TypeRef':
                parent = refs[key]['escopo_ou_blob']
                if parent.startswith('0x01'):
                    label = symbols[resolve(int(parent,16))][2]+'+'+label
        elif kind=='MemberRef':
            parent = resolve(t.resolve(row,'Class').token)
            label = symbols[parent][2]+'::'+t.resolve(row,'Name')
            detail = reader.signatures.read(row)
            sig = ('instance ' if detail.flags&32 else '')+detail.type_name
            if detail.kind=='method':
                sig += '('+', '.join(detail.parameters)+')'
        elif kind=='MethodSpec':
            parent = resolve(t.resolve(row,'Method').token)
            label = reader._label(row)
            sig = symbols[parent][3]
        elif kind=='StandAloneSig':
            label = 'locals'
            sig = ', '.join(reader.signatures.read(row).parameters)
        else:
            raise ValueError(key)
    symbols[key] = (kind,parent,label,sig)
    return key


kinds = dict(OPS.values())
jump = {op for op,k in kinds.items() if k in ('short','long')}
stops = {'ret','throw','rethrow','endfinally','endfilter','jmp'}
calls = {'call','callvirt','newobj'}
modes = {'ldfld':'leitura','ldsfld':'leitura','stfld':'escrita',
         'stsfld':'escrita','ldflda':'endereco','ldsflda':'endereco'}
blocks,exceptions,leave_paths = [],[],[]


def flow(key,body):
    """Blocos máximos com cortes adicionais nas fronteiras das regiões protegidas."""
    size = body.code_size
    seq = body.instructions
    starts = {0,size}
    catch_tokens = iter(reader.catches)
    for i,c in enumerate(body.clauses,1):
        assert c.kind in ('catch','finally')
        starts.update(c.try_range+c.handler_range)
        ex = next(catch_tokens) if c.kind=='catch' else ''
        if ex:
            resolve(int(ex,16))
        exceptions.append((key,i,c.kind,*map(il,c.try_range+c.handler_range),ex,c.detail))
    assert next(catch_tokens,None) is None
    for ins,nxt in zip(seq,seq[1:]):
        if ins.opcode in jump|stops|{'switch'}:
            starts.add(nxt.offset)
    for ins in seq:
        if ins.opcode in jump:
            starts.add(ins.operand)
        elif ins.opcode=='switch':
            starts.update(ins.operand)
    order = sorted(starts)
    indexes = {v.offset:i for i,v in enumerate(seq)}
    indexes[size] = len(seq)
    assert starts<=indexes.keys()
    resume = defaultdict(set)
    routes = {}
    for ins in seq:
        if ins.opcode not in ('leave','leave.s'):
            continue
        final = sorted((c for c in body.clauses if c.kind=='finally' and
                        c.try_range[0]<=ins.offset<c.try_range[1] and
                        not c.try_range[0]<=ins.operand<c.try_range[1]),
                       key=lambda c:c.try_range[1]-c.try_range[0])
        path = [c.handler_range[0] for c in final]+[ins.operand]
        routes[ins.offset] = path[0]
        for a,b in zip(path,path[1:]):
            resume[a].add(b)
        leave_paths.append((key,il(ins.offset),' '.join(map(il,path[:-1])),il(path[-1])))
    edges = 0
    for a,b in zip(order,order[1:]):
        last = seq[indexes[b]-1]
        op = last.opcode
        dest = []
        if op in ('leave','leave.s'):
            dest.append(routes[last.offset])
        elif op=='endfinally':
            owner, = [c for c in body.clauses if c.kind=='finally' and
                      c.handler_range[0]<=a<c.handler_range[1]]
            dest.extend(sorted(resume[owner.handler_range[0]]))
        elif op not in stops:
            if op in jump:
                dest.append(last.operand)
            if op=='switch':
                dest.extend(last.operand)
            if op not in ('br','br.s'):
                dest.append(b)
        assert set(dest)<=starts-{size}
        protected = [str(i) for i,c in enumerate(body.clauses,1)
                     if c.try_range[0]<=a<c.try_range[1]]
        edges += len(set(dest))
        blocks.append((key,il(a),il(b),il(last.offset),op,' '.join(map(il,dest)),
                       ' '.join(protected)))
    return len(order)-1,edges


stats = Counter()
sites = defaultdict(list)
access = defaultdict(list)
incoming = Counter()
roles = defaultdict(lambda:defaultdict(set))
listings = defaultdict(list)
matrix = []
without = []
for key,m in methods.items():
    rid = int(key,16)&0xffffff
    reader.catches = []
    body = reader.method(rid)
    name = names[m['titular']]+'::'+m['nome']
    common = [key,m['titular'],name,m['RVA']]
    if not body:
        category = 'PInvoke' if key in native else 'runtime'
        assert category=='PInvoke' or int(m['implFlags'],16)&3==3
        without.append((*common,category,m['assinatura'],native.get(key,{}).get('simbolo','')))
        matrix.append(common+[category,'',0,0,0,0,0,0,0,0,0,0,0,0,0,'',0])
        continue
    bn,en = flow(key,body)
    path = f'listagens/{(rid-1)//50*50+1:04d}.il'
    lines = listings[path]
    lines.append(f'// {key} {name} | {m["assinatura"]}')
    local = resolve(body.local_token) if body.local_token else ''
    lines.append(f'// RVA {m["RVA"]} code {body.code_size} maxstack {body.max_stack} locals {local} init {body.init_locals}')
    counts = Counter()
    for ins in body.instructions:
        op = ins.opcode
        stats[op]+=1
        if ins.token:
            target = resolve(ins.token)
            usage[target]+=1
            lines.append(f'{il(ins.offset)}  {op} {target} // {symbols[target][2]}')
            if op in calls or op=='ldftn':
                sites[key,op,target].append(il(ins.offset))
                if op in calls:
                    counts['calls']+=1
                    if target in methods:
                        incoming[target]+=1
                        counts['internal']+=1
                else:
                    counts['fn']+=1
            elif op in modes:
                access[target,op,key].append(il(ins.offset))
                roles[target][modes[op]].add(key)
                counts[modes[op]]+=1
        else:
            lines.append(str(ins))
        if op in ('ret','throw'):
            counts[op]+=1
    lines.append('')
    matrix.append(common+['CIL',path,body.code_size,len(body.instructions),bn,en,
                          len(body.clauses),counts['calls'],counts['internal'],counts['fn'],
                          counts['leitura'],counts['escrita'],counts['endereco'],
                          counts['ret'],counts['throw'],local,body.max_stack])
for path,lines in listings.items():
    (out/path).write_bytes(('\n'.join(lines)+'\n').encode())
for row in matrix:
    row.append(incoming[row[0]])
save('matriz','metodo titular nome RVA classe arquivo bytes instrucoes blocos arestas clausulas chamadas internas ldftn leituras escritas enderecos ret throw locais maxstack entradas',matrix)
save('sem_corpo','metodo titular nome RVA classe assinatura simbolo',without)
save('opcodes','opcode operando ocorrencias',[(k,kinds[k],v) for k,v in sorted(stats.items())])
save('tokens','token tabela pai nome assinatura usos_IL',[(k,*v,usage[k]) for k,v in sorted(symbols.items())])
save('chamadas','origem opcode destino quantidade locais',[
    (*k,len(v),' '.join(v)) for k,v in sorted(sites.items())])
save('acessos','campo opcode metodo quantidade locais',[
    (*k,len(v),' '.join(v)) for k,v in sorted(access.items())])
save('dados','campo nome produtores consumidores endereco',[
    (k,symbols[k][2] if k in symbols else names[fields[k]['titular']]+'::'+fields[k]['nome'],
     *(' '.join(sorted(roles[k][mode])) for mode in ('escrita','leitura','endereco')))
    for k in sorted(set(fields)|set(roles))])
save('blocos','metodo inicio limite ultima opcode sucessores clausulas_try',blocks)
save('excecoes','metodo ordem tipo try_inicio try_limite handler_inicio handler_limite token excecao',exceptions)
save('saidas','metodo leave finally destino',leave_paths)
print(len(stats),sum(stats.values()),len(blocks),len(symbols),sum(usage.values()))

# Distinguir fluxo entre métodos de referência a ponteiro de função.
graph = defaultdict(set)
reverse = defaultdict(set)
pointers = defaultdict(set)
for origin,op,target in sites:
    if op=='ldftn':
        pointers[target].add(origin)
    else:
        graph[origin].add(target)
        reverse[target].add(origin)


def closure(start,edges):
    visited = set()
    pending = list(edges[start])
    while pending:
        node = pending.pop()
        if node in methods and node not in visited:
            visited.add(node)
            pending.extend(edges[node]-visited)
    return visited


def join(items):
    return ' '.join(sorted(items))


members = defaultdict(dict)
for field,op,method in access:
    members[method].setdefault(modes[op],set()).add(field)
with Path('inventario/relacoes.csv').open(encoding='utf8') as f:
    semantics = {r['destino']:r['relacao']+' '+r['origem'] for r in csv.DictReader(f)
                 if r['relacao'] in ('get','set','add','remove')}
paths = []
for key in methods:
    reach = closure(key,graph)
    cycle = reach & closure(key,reverse) if key in reach else set()
    paths.append((key,semantics.get(key,''),join(reverse[key]),join(pointers[key]),
                  join(graph[key]),len(reach),join(cycle),
                  *(join(members[key].get(mode,())) for mode in ('leitura','escrita','endereco'))))
save('vinculos','metodo acessor chamadores referencias_ldftn alvos alcance_interno ciclo consome produz endereco',paths)
