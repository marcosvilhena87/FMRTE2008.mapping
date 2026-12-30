import unittest,struct,json,tempfile
from unittest.mock import patch
from pathlib import Path
import p07_52395 as p

def campos(v):return [1]*19+v+[20,1,1]

class Testes(unittest.TestCase):
    def test_resolver(self):
        u=lambda v:struct.pack('<I',v)
        arena={p.ROOT:u(500)+u(3),500:u(0)+u(700)+u(900),700:u(0),900:u(p.TAG),1156:u(p.ID),1104:u(1300),1328:bytes(campos(p.INICIAL))}
        def ler(i,n):return arena[i][:n]
        self.assertEqual(p.amostra(ler),((900,1300),campos(p.INICIAL)))
        arena[500]=u(0)+u(900)*2
        with self.assertRaises(ValueError):p.amostra(ler)
        arena[500]=u(0)+u(700)+u(900);arena[1328]=b'x'
        with self.assertRaises(ValueError):p.amostra(ler)
    def test_tela(self):
        self.assertEqual(p.tela('13 16 7'),p.PEDIDO)
        self.assertEqual(p.tela('10 10 19'),p.INICIAL)
        with self.assertRaises(ValueError):p.tela('0 1 2')
    def test_efeitos(self):
        i,a,b=map(campos,(p.INICIAL,p.PEDIDO,p.CRUZADO))
        for f,term in [(i,'ausente'),(a,'direto'),(b,'cruzado'),(campos([13,19,10]),'parcial')]:
            self.assertIn(term,p.parecer(i,i,f,f,f))
        self.assertIn('instável',p.parecer(i,i,b,a,b))
        self.assertIn('diferente',p.parecer(i,i,b,b,i))
        self.assertIn('inconclusivo',p.parecer(i,b,b,b,b))
        b[0]=7
        self.assertIn('22 bytes',p.parecer(i,i,b,b,b))
    def test_fluxo(self):
        with tempfile.TemporaryDirectory() as d:
            f=Path(d,'Flamengo.fm');f.write_bytes(b'original')
            answers=iter([str(f),'P07-12345678.fm','10 10 19','13 16 7','UMA','13 7 16','','','P07-12345678-Depois.fm','13 7 16'])
            state=[1,1];wait=0
            def reply(q):
                nonlocal wait
                value=next(answers)
                if value=='13 7 16':state[1]+=1
                if not value:
                    wait+=1
                    if wait==2:
                        f.with_name('P07-12345678-Depois.fm').write_bytes(b'saida')
                        state[0]+=1
                return value
            values=iter([p.INICIAL,p.INICIAL]+[p.CRUZADO]*4)
            def fake(pid):return (pid,42),campos(next(values))
            hist=[dict(base=p.digest(f),build=52395)]+[dict(jogador=str(p.ID),MAC_MAD=p.INICIAL[1:])]*6+[{}]*4+[dict(resultado='inversão não observada')]
            f.with_name('F12-58fc0990.jsonl').write_text('\n'.join(map(json.dumps,hist)),encoding='utf8')
            with patch.object(p,'os') as osmock,patch.object(p,'processos',lambda:{'fm':[state[0]],'fmrte':[state[1]]}),patch.object(p,'observar',fake),patch.object(p.uuid,'uuid4') as uid,patch('builtins.input',reply),patch('builtins.print',wraps=print),patch.object(p.time,'sleep'):
                uid.return_value.hex='12345678';osmock.name='nt';p.main()
            rows=[json.loads(z) for z in next(Path(d).glob('P07-*.jsonl')).read_text(encoding='utf8').splitlines()]
            self.assertIn('cruzado persistente',rows[-1]['parecer'])
            self.assertEqual(len(rows),9)
            self.assertEqual(f.read_bytes(),b'original')
if __name__=='__main__':unittest.main()
