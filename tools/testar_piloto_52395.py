"""Testes sem jogo ou processos reais."""
from unittest import TestCase,main
from unittest.mock import patch
from tempfile import TemporaryDirectory
from pathlib import Path
import json
import piloto_52395 as p
class Piloto(TestCase):
    def test_files(self):
        with TemporaryDirectory() as td:
            src=Path(td,'caso.fm');src.write_bytes(b'fixture')
            h,copies=p.criar(src,'F12')
            self.assertTrue(all(p.digest(c)==h for c in copies))
            with self.assertRaises(FileExistsError):p.criar(src,'F12')
            self.assertEqual(src.read_bytes(),b'fixture')
    def test_valores(self):
        for s in ['1','0 2','1 21','A B','1 3 4']:
            with self.assertRaises(ValueError):p.par(s)
    def test_resultados(self):
        a=[3,17];b=[17,3]
        for result,expected in [([a,b,b],'persistente'),([a,b,a],'imediata'),([a,a,a],'não observada'),([a,[3,3],b],'inconclusivo')]:
            self.assertIn(expected,p.classificar([a]*3,result))
        self.assertIn('inconclusivo',p.classificar([a,a,b],[a,b,b]))
    def test_hash(self):
        with patch.object(p.subprocess,'check_output',return_value=json.dumps([dict(nome=k,arquivo='X',pid=i,inicio='T') for i,k in enumerate(['fm','FMRTE'])])),patch.object(p,'digest',side_effect=[p.FM,'errado']):
            with self.assertRaisesRegex(ValueError,'SHA-256'):p.processos()
    def test_roteiro(self):
        with TemporaryDirectory() as td:
            src=Path(td,'base.fm');src.write_bytes(b'fixture')
            current=0
            def reply(q):
                nonlocal current
                if 'Caminho' in q:return str(src)
                if 'Confirme' in q:
                    current+=1
                    return 'F12-12345678-'+('Controle' if current<=3 else 'Teste')+('-Depois' if current in (3,6) else '')+'.fm'
                if 'ID numérico' in q:return '123'
                if 'Novas' in q:return '3 17' if current<5 else '17 3'
                if 'UMA' in q:return 'UMA'
                if 'Aguarde' in q:
                    name='Controle' if current==2 else 'Teste'
                    Path(td,'F12-12345678-'+name+'-Depois.fm').write_bytes(b'saida')
                return ''
            def fake():
                return {'fm':[(0,1,1,2,3,3,4)[current],0,p.FM],'fmrte':[current,1,p.EDITOR]}
            with patch.object(p,'processos',fake),patch.object(p,'os') as osmock,patch.object(p.uuid,'uuid4') as uid,patch('builtins.input',reply),patch('builtins.print',wraps=print):
                osmock.name='nt';uid.return_value.hex='12345678';p.main()
            log=[json.loads(s) for s in next(Path(td).glob('*.jsonl')).read_text(encoding='utf8').splitlines()]
            self.assertEqual(len(log),12)
            self.assertIn('persistente',log[-1]['resultado'])
            self.assertEqual(src.read_bytes(),b'fixture')
if __name__=='__main__':main()
