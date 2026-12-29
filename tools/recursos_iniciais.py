"""Cruza os recursos distribuídos com as chaves literais de inicialização."""
import ast
import csv
import hashlib
import sys
from pathlib import Path
from xml.etree import ElementTree as ET

if not __debug__:
    raise RuntimeError('Execute sem -O')
root = Path(sys.argv[1])
base = Path('inicializacao')
blobs = {
    'config.xml':'0592c3e7f58922f64d6c48205ade2f524d731505',
    'Languages/english.xml':'b0824c3895cd0bb4393ec82eb2a150e3692af5bb',
    'Languages/portugues.xml':'1e190b3f6695b92e91a701f1b3c59530fda083bc',
    'images/toolbar/OptionsButton.png':'7d426bfbec0ae7b5d1626dc58e92fd38cf34e431',
    'images/toolbar/currentPerson-Normal.png':'5b4d9822aeb691b43d384922cff62615136b9ac6'
}
for name,expected in blobs.items():
    data = (root/name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==expected,name
config = ET.parse(root/'config.xml')
assert [config.findtext(key) for key in ('LangFile','Currency','Debug','AttributesRangeMultiplier')]==[
    'english.xml','Pound','False','5']
keys = []
for lang in ['english','portugues']:
    entries = [r.get('key') for r in ET.parse(root/'Languages'/(lang+'.xml')).iter('DictionaryEntry')]
    assert len(set(entries))==len(entries)
    keys.append(set(entries))
en,pt = keys
assert (len(en),len(pt),len(en|pt))==(546,544,550)
with (base/'instrucoes.csv').open(encoding='utf8',newline='') as f:
    rows = list(csv.DictReader(f))
with (base/'idiomas.csv').open('w',encoding='utf8',newline='') as f:
    w = csv.writer(f,lineterminator='\n')
    w.writerow(['rid','IL','chave','english','portugues'])
    for i,r in enumerate(rows):
        if r['simbolo'].endswith('Multilang::getString'):
            before = rows[i-1]
            if before['opcode']=='ldstr':
                key = ast.literal_eval(before['simbolo'])
                assert key in en&pt
                w.writerow([r['rid'],r['IL'],key,'sim','sim'])
            else:
                assert before['simbolo'].endswith('Control::get_Name')
                w.writerow([r['rid'],r['IL'],'Control.Name','dinâmico','dinâmico'])
print('OK: configuração, imagens, 550 chaves distintas e consultas literais.')
