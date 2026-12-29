"""Conferência de caminhos CIL, com falhas injetadas e disco simbólico."""
import sys
from tempfile import TemporaryDirectory
from consolidacao_preferencias import gerar,out,rows,load,token,Path,scenarios
from verificar_preferencias import check

def verify(original=None):
    check(original)
    _,c=load()
    with TemporaryDirectory() as tmp:
        gerar(Path(tmp))
        for p in Path(tmp).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes()
    for x in rows('preferencias/consolidacao/atributos'):
        for key,op,shift in [('leitura',597,1),('escrita',605,-1)]:
            r,i=x[key].split('/')
            code=c[int(r)]
            j=next(j for j,t in enumerate(code) if t[0]==i)
            assert code[j][2]==token(op) and code[j+shift][2]==x['token'],x
    for x in rows('preferencias/consolidacao/contratos'):
        for n,k in [(279,'IL279'),(281,'IL281')]:
            j=next(j for j,t in enumerate(c[n]) if t[0]==x[k])
            assert c[n][j][2]==token(1093 if x['moeda']=='EUR' else 1094)
        if x['campo']=='GoalBonus':
            assert not any(x[k] for k in ('leitura','escrita','destino'))
            continue
        for key,r in [('leitura',599),('escrita',603)]:
            owner,i=x[key].split('/')
            assert next(t[2] for t in c[int(owner)] if t[0]==i)==token(r)
    for f in (1,5):
        values=[x for x in rows('preferencias/consolidacao/precisao') if int(x['fator'])==f and int(x['interno'])<=100]
        assert len(values)==101
        assert sum(int(x['perda'])>0 for x in values)==(80 if f==5 else 0)
    states=list(scenarios(c))
    assert [x[7] for x in states]==['anterior','nova','anterior','padrão','indeterminada','nova','nova','nova','parcial','padrão']
    assert all(x[3]=='nova' and x[6]=='limpo' for x in states[1:])
    assert states[6][4:6]==['anterior','anterior'] and states[7][4:6]==['parcial','anterior']
    assert [x[1] for x in states[1:6]]==[True,False,False,False,False]
    assert all('168/IL_005E' in x[-1] for x in states[1:])
    print('09.1 OK')
if __name__=='__main__':verify(sys.argv[1:3] or None)
