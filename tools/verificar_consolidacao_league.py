"""Verifica as matrizes da Fase 08.1 com imagem opcional."""
import sys
from tempfile import TemporaryDirectory
from pathlib import Path
from consolidacao_league import gerar,rows,versoes
from verificar_league import verify

def table(n):
    return list(rows('league/consolidacao/'+n))

def check():
    verify()
    if len(sys.argv)>1:
        with TemporaryDirectory() as tmp:
            gerar(sys.argv[1],Path(tmp))
            for p in Path('league/consolidacao').glob('*.csv'):
                assert p.read_bytes()==(Path(tmp)/p.name).read_bytes(),p
    div={r['classe']:int(r['ID']) for r in table('divisoes')}
    assert list(div.values())==[102423,107191,107192]
    phases=table('fases')
    assert [int(r['padrao']) for r in phases]==[20,20,128,32,16,8]
    assert all(r['chaves']=='2 0 1 3' for r in phases)
    assert [int(r['destino']) for r in table('destinos')]==[107191,102423,107192,107191,1301432,107191]
    assert [r['VA_DC2E60'] for r in table('criterios')]==['0xdc2efa']*3+['0xdc2fb6','0xdc2fe0','0xdc2fc2','0xdc2faa','0xdc2efa','0xdc2fce','0xdc2f49','0xdc2f49']
    for v in versoes:
        widths=[r for r in table('larguras') if int(r['build'])==v]
        assert len(widths)==9
        ops={(x['rid']+'/'+x['IL']):x for x in rows('league/operacoes') if int(x['build'])==v}
        for x in widths:
            for mode,y in [('R',x['leitura']),('W',x['escrita'])]:
                if not y:continue
                op=ops[y]
                assert op['modo']==mode and op['endereco']=='R+'+x['delta']
                assert {'Byte':1,'Int16':2,'Int32':4}[op['tipo']]==int(x['bytes_editor'])
            assert bool(x['bytes_nativos'])==(v==52395)
        if v==52395:
            assert [r['delta'] for r in widths if r['bytes_nativos']!=r['bytes_editor']]==['26','28']
    print('Consolidação OK')
if __name__=='__main__':check()
