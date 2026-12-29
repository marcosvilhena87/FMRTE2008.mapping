"""Verificação offline da fase 02. Não requer o editor, o jogo ou o leitor externo."""
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
import ast
from memoria import generate,rows,read,load,token,out
from cenarios_iniciais import execute_version

if not __debug__:
    raise RuntimeError('Execute sem -O')
methods,code = load()
table = rows('memoria/metodos')
assert len(table)==160 and len({x['rid'] for x in table})==160
assert Counter(r['classe'] for r in table)=={'CIL':122,'PInvoke':6,'runtime':32}
assert sum(int(x['instrucoes']) for x in table)==5506
assert len(rows('memoria/tipos'))==29
layouts = rows('memoria/layouts')
assert len(layouts)==115 and len({r['campo'] for r in layouts})==115
assert {r['nome']:r['constante'] for r in layouts if r['titular']=='0x02000033' and r['constante']}=={
    'v8_0_0':'0','v8_0_1':'1','v8_0_2v1':'2','v8_0_2v2':'3'}
assert [r['offset_explicito'] for r in layouts if r['offset_explicito']]==['0','0','2']
assert {r['pack_tipo'] for r in layouts if r['titular'] in ('0x0200005F','0x02000060')}=={'1'}


def evaluate(n,profile,fields):
    """Interpreta o subconjunto dos sete seletores de configuração e dos inicializadores."""
    seq = code[n]
    labels = {x[0]:j for j,x in enumerate(seq)}
    stack,pc = [],0
    local = None
    while pc<len(seq):
        at,op,arg,label = seq[pc]
        pc+=1
        if op=='ldarg.0':
            stack.append(profile)
        elif op=='stloc.0':
            local = stack.pop()
        elif op=='ldloc.0':
            stack.append(local)
        elif op=='switch':
            pc = labels[arg[1:-1].split(', ')[stack.pop()]]
        elif op=='call':
            assert arg.startswith('0x06')
            assert evaluate(int(arg[4:],16),profile,fields) is None
        elif op=='ldstr':
            stack.append(ast.literal_eval(label))
        elif op.startswith('ldc.i4'):
            stack.append(int(arg) if arg else -1 if op.endswith('m1') else int(op[-1]))
        elif op=='stsfld':
            fields[arg] = str(stack.pop())
        elif op=='ret':
            assert len(stack)<=1
            return stack.pop() if stack else None
        else:
            raise AssertionError((n,at,op))
    raise AssertionError(n)


profiles = [('8.0','44497'),('8.0.1','48774'),('8.0.2','52395'),('8.0.2','52512')]
offsets = rows('memoria/offsets')
assert Counter(x['abertura'] for x in offsets)=={
    'comum':304,'variável':13,'somente alternativo':2,'sem atribuição':1}
compare = rows('memoria/comparacao')
cases = rows('memoria/seletores')
for p,col in enumerate(('v800','v801','v802a','v802b')):
    assert execute_version(*profiles[p])==(p,1,0)
    merged = {}
    for n in (366,996,293,758,1175,505,969):
        fields = {}
        value = evaluate(n,p,fields)
        expected, = [r for r in cases if int(r['rid'])==n and int(r['perfil'])==p]
        assert ('' if value is None else str(value))==expected['valor_ou_referencia']
        assert fields=={r['campo']:r[col] for r in compare if int(r['seletor'])==n and r[col]}
        if n not in (505,969):
            merged.update(fields)
        if n==969 and p==2:
            assert value==-1 and not fields
    assert all(merged.get(r['campo'],'')==r[col] for r in offsets)
assert {r['nome'].split('::')[-1] for r in offsets if r['v802a']!=r['v802b']}=={
    'OffsetNation','OffsetStaff','OffsetPlayerStaff','OffsetGamer'}
assert all(int(r['v802b'])-int(r['v802a'])==16 for r in offsets if r['v802a']!=r['v802b'])
calls = read('chamadas')
consumers = rows('memoria/consumidores')
assert {(token(int(r['rid'])),r['IL'],token(int(r['servico']))) for r in consumers}=={
    (r['origem'],at,r['destino']) for r in calls if r['destino'] in {token(n) for n in range(594,606)}
    for at in r['locais'].split()}
writes = [r for r in consumers if int(r['servico'])>=602]
assert len(consumers)==725 and len(writes)==262 and all(r['seguinte']=='pop' for r in writes)
assert all(not any(x['destino']==token(n) for x in calls)
           for n in (588,589,596,600,1340,1342,1346,1348,1367,1368,1369,1370,1388,1392,1393,1420))
for n,expected in [(1340,1344),(1341,1345),(1342,1347),(1368,1372),(1369,1373),(1370,1374),(1388,1394)]:
    assert [arg for at,op,arg,label in code[n] if op=='ldftn']==[token(expected)]
resource = rows('memoria/recursos')
def sites(n):
    return Counter(r['rid'] for r in resource if r['destino']==token(n))
assert sites(1409)==sites(1410) and sum(sites(1409).values())==21
assert all(not r['clausulas'] for r in resource if r['destino'] in (token(1409),token(1410)))
assert all(r['seguinte']=='pop' for r in resource if r['destino'] in {token(1417),token(1418),token(1419)})
assert [arg for _,op,arg,label in code[605] if label.endswith('::GetBytes')]==['0x0A00025F']
assert [r['assinatura'] for r in read('tokens') if r['token']=='0x0A00025F']==['uint8[](int16)']
assert [x[1] for x in code[1412]][5:9]==['ldlen','conv.i4','ldc.i4.1','sub']
assert not any(x[1]=='ldarg.0' for x in code[1408])
with TemporaryDirectory() as tmp:
    generate(Path(tmp))
    for p in Path(tmp).glob('*.csv'):
        assert p.read_bytes()==(out/p.name).read_bytes(),p.name
print('OK: 4 perfis, 28 ramos interpretados, 320 campos, 725 chamadas, recursos e reprodução.')
