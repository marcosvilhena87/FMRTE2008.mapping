"""Conferência independente do layout e dos cenários estáticos."""
from contrato import gerar, out, load, rid
from tempfile import TemporaryDirectory
from pathlib import Path
import csv
from datetime import date,timedelta
from collections import Counter

def ler(nome):
    with (out/(nome+'.csv')).open(encoding='utf8') as f:
        return list(csv.DictReader(f))

with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    assert sorted(p.name for p in out.glob('*.csv'))==sorted(p.name for p in Path(tmp).glob('*.csv'))
    for p in out.glob('*.csv'):
        assert p.read_bytes()==(Path(tmp)/p.name).read_bytes()
m,c=load()
audit=ler('auditoria')
assert len(audit)==576
layout={'pPointer':(4,4),'cPointer':(8,4),'salario':(16,4),'dataInicioDM':(24,2),
        'dataInicioAno':(26,2),'dataFimDM':(32,2),'dataFimAno':(34,2),'squadStatus':(37,1),
        'transfLoanStatus':(39,1),'unhappy':(40,8),'happiness':(48,1),'squadNumber':(49,1),
        'apearsBonus':(72,4),'cleanSheetBonus':(80,4),'agreedPrice':(56,4)}
for b in (44497,48774,52395,52512):
    for rota in ('jogador','híbrido','híbrido via Coach','técnico','humano','empréstimo'):
        loan=rota=='empréstimo'
        buf=bytearray([0xAA]*88)
        for rw in 'RW':
            expected={k for k,(d,w) in layout.items() if (d<=34 or d==56 if loan else d!=56) and (rw=='R' or d>8)}
            seen=set()
            for x in audit:
                if (x['build'],x['rota'],x['sentido'])!=(str(b),rota,rw):continue
                d,w=layout[x['campo']]
                assert (d,w)==(int(x['delta_C']),int(x['bytes']))
                assert int(x['resolver'])==(368 if loan else 367 if rota=='jogador' else 1181)
                assert x['campo'] not in seen
                seen.add(x['campo'])
                assert buf[d:d+w]==bytes([170])*w
                if rw=='W':buf[d:d+w]=bytes(w)
            assert seen==expected
        assert buf[76:80]==bytes([170])*4
assert len([x for x in ler('referencias') if x['token']=='0x0400018E'])==1
assert len(ler('eventos'))==25
assert {int(x['entrada']) for x in ler('status') if x['igual']=='1'}=={a+b for a in [1,4,8,16] for b in [0,2,64]}
for n in (279,281):
    calls=Counter(rid(a) for _,_,a,_ in c[n] if a.startswith('0x06'))
    assert [calls[k] for k in range(1093,1097)]==[6,6,0,0]
for rate,expected in [(1,10000),(1.45,21025),(1.93,37249)]:
    assert round(round(10000*rate)*rate)==expected
for year in (2007,2008,2100):
    start=date(year,1,1)
    for dm in range((date(year+1,1,1)-start).days):
        assert (start+timedelta(days=dm)).timetuple().tm_yday-1==dm
for bit in range(64):
    assert int(ler('idiomas')[bit]['mascara'],16)==1<<bit
print('OK. Layout, proteção dos intervalos, status, moedas, datas, eventos e máscaras.')
