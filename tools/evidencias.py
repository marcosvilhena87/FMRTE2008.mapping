"""Extrai referências diretas e pares de instruções, sem executar a imagem."""
import csv
import hashlib
import sys
from pathlib import Path

image = Path(sys.argv[1])
if hashlib.sha256(image.read_bytes()).hexdigest() != 'e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07':
    raise ValueError('Imagem divergente')
sys.path.insert(0, str(Path(sys.argv[2]).resolve()))
from tools.cil import CILReader

reader = CILReader.from_file(image)
tables = reader.tables
owners = {}
for row in tables.rows('TypeDef'):
    for column in ('FieldList','MethodList'):
        for item in tables.members(row,column):
            owners[item.token] = row.token


def target(key):
    row = tables.resolve_token(key)
    if row.table == 'MethodSpec':
        row = tables.resolve(row,'Method')
    if row.table == 'MemberRef':
        row = tables.resolve(row,'Class')
    return owners.get(row.token,row.token)


def tok(key):
    return f'0x{key:08X}' if key else ''


folder = Path('arquitetura')
folder.mkdir(exist_ok=True)
uses = {}
stores = []
bodies = 0
for method in tables.rows('MethodDef'):
    body = reader.method(method.rid)
    if body is None:
        continue
    bodies += 1
    previous = None
    for ins in body.instructions:
        if ins.token and ins.opcode!='ldstr':
            key = (tok(method.token),ins.opcode,tok(target(ins.token)))
            loc = f'IL_{ins.offset:04X}'
            entry = uses.setdefault(key,[loc,tok(ins.token),0])
            entry[2] += 1
            if ins.opcode in ('stfld','stsfld') and previous:
                stores.append((tok(ins.token),tok(method.token),loc,previous.opcode,
                               tok(previous.token),str(previous.operand) if not previous.token else ''))
        previous = ins
assert bodies==1375
for file,header,rows in [
    ('usos','metodo opcode tipo primeiro_IL primeiro_token ocorrencias',
     [(*key,*value) for key,value in sorted(uses.items())]),
    ('escritas','campo metodo IL anterior token_anterior operando',stores)]:
    with (folder/(file+'.csv')).open('w',encoding='utf8',newline='') as f:
        w = csv.writer(f,lineterminator='\n')
        w.writerow(header.split())
        w.writerows(rows)
print(bodies,len(uses),len(stores))
