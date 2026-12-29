"""Fase 01. Projeção das listagens originais com cruzamento de eventos e blocos."""
import argparse
import csv
import hashlib
import sys
from collections import defaultdict
from pathlib import Path

if not __debug__:
    raise RuntimeError('Execute sem -O')
folder = Path('inicializacao')


def read(name):
    with Path('cil',name+'.csv').open(encoding='utf8',newline='') as f:
        return list(csv.DictReader(f))


def token(rid):
    return f'0x06{rid:06X}'


def rid(key):
    assert key.startswith('0x06')
    return int(key[4:],16)


def load():
    methods = {rid(x['metodo']):x for x in read('matriz')}
    code = defaultdict(list)
    for path in sorted(Path('cil/listagens').glob('*.il')):
        for line in path.read_text(encoding='utf8').split('\n'):
            if line.startswith('// 0x'):
                n = rid(line.split()[1])
                assert path.name==Path(methods[n]['arquivo']).name
            if line.startswith('IL_'):
                text,_,label = line.partition(' // ')
                at,op,*arg = text.split(maxsplit=2)
                code[n].append((at,op,arg[0] if arg else '',label))
    return methods,code


def check_image(image,repo,code,scope):
    sha = hashlib.sha256(Path(image).read_bytes()).hexdigest()
    if sha!='e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07':
        raise ValueError('Imagem divergente')
    sys.path.insert(0,str(Path(repo).resolve()))
    from tools.cil import CILReader
    reader = CILReader.from_file(image)
    t = reader.tables
    assert t.metadata.cli.entry_point_token==int(token(499),16)
    attr = t.row('CustomAttribute',26)
    assert t.resolve(attr,'Parent').rid==499
    assert reader._label(t.resolve(attr,'Type'))=='System.STAThreadAttribute::.ctor'
    for n in scope:
        body = reader.method(n)
        expected = []
        for ins in body.instructions if body else ():
            text = str(ins).split(maxsplit=2)
            expected.append((text[0],text[1],f'0x{ins.token:08X}' if ins.token else
                             text[2] if len(text)>2 else ''))
        assert expected==[i[:3] for i in code[n]],n
    print('Imagem, ponto de entrada, atributo STA e instruções conferidos.')


def generate(dest,image=None,repo=None):
    methods,code = load()
    links = {rid(x['metodo']):x for x in read('vinculos')}
    # Separar dependências diretas, callbacks, inicializadores implícitos e rotas paralelas.
    roots = {
        'entrada':{499,86,132},
        'callback':{133,137,1345,592,593,607,608,609},
        'inicializador':{614,640,629,962,1193,789,301,1007,1414,517,986,1101},
        'janela':{83,142,147,165},
    }
    categories = {n:k for k,items in roots.items() for n in items}
    queue = list(categories)
    for n in queue:
        for key in links[n]['alvos'].split():
            if key.startswith('0x06') and rid(key) not in categories:
                categories[rid(key)] = 'dependência'
                queue.append(rid(key))
    for n in [87,*range(76,83),580,582,588,589,606,610,612,613,1343,505,506,968,969]:
        categories.setdefault(n,'comparação')
    for n in [89,131,168,169,484,*range(62,72),*range(623,653),*range(175,183),
              *range(615,623),*range(1349,1361)]:
        categories.setdefault(n,'fronteira')
    scope = sorted(categories)
    if image:
        check_image(image,repo,code,scope)
    dest.mkdir(exist_ok=True,parents=True)

    def save(name,header,rows):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w = csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(rows)

    blocks = defaultdict(dict)
    for b in read('blocos'):
        blocks[rid(b['metodo'])][b['inicio']] = b
    ex = [c for c in read('excecoes') if rid(c['metodo']) in categories]
    save('excecoes',' '.join(ex[0]),[c.values() for c in ex])
    inventory,trace,events,controls = [],[],[],[]
    for n in scope:
        m = methods[n]
        assert len(code[n])==int(m['instrucoes'])
        inventory.append((n,token(n),m['nome'],categories[n],m['classe'],m['instrucoes'],
                          m['blocos'],m['clausulas'],m['arquivo'],links[n]['chamadores'],
                          links[n]['referencias_ldftn']))
        for j,(at,op,arg,label) in enumerate(code[n]):
            if at in blocks[n]:
                block = blocks[n][at]
            trace.append((n,token(n),at,block['inicio'],op,arg,label,block['clausulas_try'],
                          block['sucessores'] if block['ultima']==at else ''))
            if n==84 and op=='stfld':
                controls.append((at,arg,label,code[n][j-1][0],code[n][j-1][3]))
            if op!='ldftn':
                continue
            ctor = code[n][j+1]
            site = code[n][j+2]
            assert ctor[1]=='newobj'
            if '::add_' in site[3]:
                origin = code[n][j-2]
                source = origin[3] if origin[1]=='ldfld' else {
                    'ldloc.2':'RegularMemoryScan','ldarg.0':'this'}.get(origin[1],'ScanFunctions')
                events.append((n,source,at,arg,label,ctor[0],ctor[3],site[0],site[3]))
    save('metodos','rid token nome grupo classe instrucoes blocos clausulas arquivo chamadores ldftn',inventory)
    save('instrucoes','rid metodo IL bloco opcode operando simbolo protegido_por sucessores',trace)
    save('eventos','rid emissor ldftn alvo manipulador newobj delegado inscricao evento',events)
    save('componentes','atribuicao campo nome anterior simbolo_anterior',controls)
    # Extrair a implementação de cada case do switch na ordem real dos destinos.
    dispatch = []
    for n in (366,996,293,758,1175):
        lines = code[n]
        jump, = [x for x in lines if x[1]=='switch']
        for profile,target in enumerate(jump[2].strip('()').split(', ')):
            idx = next(i for i,x in enumerate(lines) if x[0]==target)
            case = lines[idx:]
            call = next(x for x in case if x[1]=='call')
            dispatch.append((profile,n,jump[0],target,call[0],call[2],call[3]))
    save('perfis','perfil seletor switch destino chamada token rotina',dispatch)
    print(len(scope),'métodos,',len(trace),'instruções,',len(events),'inscrições,',len(ex),'cláusulas')


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--original',nargs=2,metavar=('EXE','FM_MAPPING'))
    args = p.parse_args()
    generate(folder,*(args.original or []))
