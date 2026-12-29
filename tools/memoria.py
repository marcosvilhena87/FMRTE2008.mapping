"""Fase 02. Extrai evidência estática, sem executar código do editor."""
import ast
import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path
from inicializacao import load, read, token, rid, check_image

if not __debug__:
    raise RuntimeError('Execute sem -O')
out = Path('memoria')
families = {0x25:'ScanFunctions',0x33:'GameVersions',0x34:'GameSetup',
            0x4C:'RegularMemoryScan',0x50:'IrregularMemoryScan',
            0x54:'MemoryFreeze',0x5B:'ProcessMemoryReader'}
selectors = (366,996,293,758,1175,505,969,1098,1099)


def rows(name):
    with Path(name+'.csv').open(encoding='utf8',newline='') as f:
        return list(csv.DictReader(f))


def constant(item):
    at,op,arg,label = item
    if op=='ldstr':
        return ast.literal_eval(label)
    if op in ('ldc.i4','ldc.i4.s'):
        return int(arg)
    if op=='ldc.i4.m1':
        return -1
    assert op.startswith('ldc.i4.'),item
    return int(op[-1])


def profiles(code,save):
    # Caminhos retos do switch até ret, seguindo somente as rotinas de constantes.
    assignments = defaultdict(dict)
    dispatch = []
    support = set(selectors)
    for n in selectors:
        seq = code[n]
        sw, = [r for r in seq if r[1]=='switch']
        for p,at in enumerate(sw[2].strip('()').split(', ')):
            first = next(j for j,i in enumerate(seq) if i[0]==at)
            last = next(j for j in range(first,len(seq)) if seq[j][1]=='ret')
            case = seq[first:last+1]
            callees = [rid(i[2]) for i in case if i[1]=='call' and i[2].startswith('0x06')]
            result = case[-2]
            value = constant(result) if result[1].startswith('ldc') else ''
            if n in (1098,1099):
                value = constant(case[0])
            dispatch.append((n,p,sw[0],at,' '.join(map(str,callees)),value,case[-1][0]))

            def visit(method,ls):
                support.add(method)
                for j,(loc,op,arg,label) in enumerate(ls):
                    if op=='call' and arg.startswith('0x06'):
                        child = rid(arg)
                        assert child in (291,365,504,754,755,756,967,991,992,993,994,1170,1171,1172,1173)
                        visit(child,code[child])
                    elif op=='stsfld':
                        assert p not in assignments[n,arg,label]
                        assignments[n,arg,label][p] = (constant(ls[j-1]),f'{method}@{loc}')
            if n not in (1098,1099):
                visit(n,case)
    result = []
    for (n,key,label),values in sorted(assignments.items()):
        pairs = [values.get(p,('','')) for p in range(4)]
        state = 'parcial' if len(values)!=4 else 'variável' if len(set(v[0] for v in pairs))>1 else 'comum'
        result.append((n,key,label,state,*(v[0] for v in pairs),*(v[1] for v in pairs)))
    save('seletores','rid perfil switch inicio chamadas_internas valor_ou_referencia ret',dispatch)
    save('comparacao','seletor campo nome classe v800 v801 v802a v802b fonte0 fonte1 fonte2 fonte3',result)
    # Evitar contar inicializadores independentes de clubes e nações como parte da abertura.
    by_field = defaultdict(list)
    for a in result:
        by_field[a[1]].append(a)
    data = {r['campo']:r for r in read('dados')}
    usage = []
    for r in rows('inventario/campos'):
        if not r['nome'].startswith('Offset'):
            continue
        key = r['token']
        active = [v for v in by_field[key] if v[0] not in (505,969)]
        assert len(active)<=1
        item = data[key]
        state = active[0][3] if active else 'somente alternativo' if by_field[key] else 'sem atribuição'
        usage.append((key,item['nome'],state,*((active[0][4:8]) if active else ('',)*4),
                      item['produtores'],item['consumidores'],item['endereco']))
    save('offsets','campo nome abertura v800 v801 v802a v802b produtores consumidores endereco',usage)
    return support


def generate(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)

    def save(file,header,records):
        with (dest/(file+'.csv')).open('w',encoding='utf8',newline='') as f:
            writer = csv.writer(f,lineterminator='\n')
            writer.writerow(header.split())
            writer.writerows(records)

    methods,code = load()
    definitions = rows('inventario/definicoes')
    groups = {}
    for row in definitions:
        key = row['token']
        num = int(key[4:],16)
        if num in families:
            groups[key] = families[num]
        elif row['titular'] in groups:
            groups[key] = groups[row['titular']]
        elif num in (0x58,0x59,0x5A):
            groups[key] = 'Argumentos de eventos'
    primary = {n for n,m in methods.items() if m['titular'] in groups}
    support = profiles(code,save)
    selected = primary|support
    links = {rid(x['metodo']):x for x in read('vinculos')}
    fields = {r['token']:r for r in rows('inventario/campos') if r['titular'] in groups}
    if original:
        image,repo = original
        check_image(image,repo,code,selected)
        from tools.cil import CILReader
        t = CILReader.from_file(image).tables
        const = {}
        for row in t.rows('Constant'):
            key = f"0x{t.resolve(row,'Parent').token:08X}"
            if key in fields:
                const[key] = int.from_bytes(t.resolve(row,'Value'),'little',signed=row.values['Type'] in (4,6,8,10))
        offsets = {f"0x04{x.values['Field']:06X}":x.values['Offset'] for x in t.rows('FieldLayout')}
        pack = {f"0x02{x.values['Parent']:06X}":x.values['PackingSize'] for x in t.rows('ClassLayout')}
        assert set(const)=={key for key,r in fields.items() if 'literal' in r['modificadores']}
        save('layouts','campo titular nome tipo modificadores constante offset_explicito pack_tipo',[
            (key,r['titular'],r['nome'],r['tipo_ou_base'],r['modificadores'],const.get(key,''),
             offsets.get(key,''),pack.get(r['titular'],'')) for key,r in fields.items()])
    save('tipos','token nome grupo titular base campos metodos propriedades eventos',[
        (r['token'],r['nome'],groups[r['token']],r['titular'],r['base'],r['campos'],
         r['metodos'],r['propriedades'],r['eventos']) for r in rows('arquitetura/tipos') if r['token'] in groups])
    blocks = defaultdict(dict)
    for b in read('blocos'):
        blocks[rid(b['metodo'])][b['inicio']] = b
    ex = [x for x in read('excecoes') if rid(x['metodo']) in selected]
    save('excecoes',' '.join(ex[0]),[x.values() for x in ex])
    trace,inventory,dependencies,resources,io = [],[],[],[],[]
    kinds = {'call','callvirt','newobj','ldftn'}
    for n,m in methods.items():
        if n in selected:
            link = links[n]
            inventory.append((n,token(n),m['nome'],groups.get(m['titular'],'Comparação de perfis'),
                              m['classe'],m['instrucoes'],m['blocos'],m['clausulas'],m['arquivo'],
                              link['chamadores'],link['referencias_ldftn']))
        for j,(at,op,arg,label) in enumerate(code[n]):
            target = rid(arg) if arg.startswith('0x06') else None
            after = code[n][j+1][1] if j+1<len(code[n]) else ''
            if n in selected:
                if at in blocks[n]:
                    b = blocks[n][at]
                trace.append((n,token(n),at,b['inicio'],op,arg,label,b['clausulas_try'],
                              b['sucessores'] if at==b['ultima'] else ''))
                if (target in (1408,1409,1410,1411,1412,1413,1415,1416,1417,1418,1419,1420)
                        or label.startswith(('System.Threading.','System.Timers.','System.IDisposable::'))):
                    resources.append((n,at,op,arg,label,after,b['clausulas_try']))
            if op in kinds and (n in selected or target in selected):
                direction = 'entrada' if n not in selected else 'interno' if target in selected else 'saída'
                dependencies.append((n,at,op,arg,label,direction,after))
            if op in kinds and target in range(594,606):
                io.append((n,m['nome'],at,target,methods[target]['nome'],after))
    save('metodos','rid token nome grupo classe instrucoes blocos clausulas arquivo chamadores ldftn',inventory)
    save('instrucoes','rid token IL bloco opcode operando simbolo clausulas sucessores',trace)
    save('dependencias','rid IL opcode destino simbolo direcao seguinte',dependencies)
    save('recursos','rid IL opcode destino simbolo seguinte clausulas',resources)
    save('consumidores','rid origem IL servico destino seguinte',io)
    print(len(groups),len(primary),len(support),len(trace),len(dependencies),len(io),len(fields))
    print(Counter(methods[n]['classe'] for n in primary))


if __name__=='__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--original',nargs=2,metavar=('EXE','FM_MAPPING'))
    args = parser.parse_args()
    generate(original=args.original)
