"""Testes sintéticos e conferência de cobertura da fase 06.1."""
from consolidar_club import *
from tempfile import TemporaryDirectory

def execute(code,arg,fields,mem):
    st=[]
    local={}
    skip=None
    for i,o,a,s in code:
        if skip and skip!=i:continue
        skip=None
        if o=='ldsfld':st.append(fields[s.split('::')[-1]])
        elif o=='ldarg.0':st.append(arg)
        elif o.startswith('ldc.i4'):st.append(numero((i,o,a,s)))
        elif o.startswith('stloc.'):local[o[-1]]=st.pop()
        elif o.startswith('ldloc.'):st.append(local[o[-1]])
        elif o=='add':st.append(st.pop()+st.pop())
        elif o=='mul':st.append(st.pop()*st.pop())
        elif o=='call' and a==token(599):st.append(mem[st.pop()])
        elif o=='bne.un.s':
            if st.pop()!=st.pop():skip=a
        elif o=='ret':return st.pop()
        else:raise AssertionError(o)

def verify():
    def table(n):return list(rows('club/consolidacao/'+n))
    with TemporaryDirectory() as d:
        gerar(Path(d))
        for p in Path(d).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes()
    m,c=load()
    assert [x[3] for x in c[984] if x[0]=='IL_000B']==['FMRTE.GameClasses.Teams::getClubIdAtIndex']
    assert {int(x['byte']) for x in table('despacho') if x['IL1138']!='IL_0201'}=={0,3,9,10,11,13,18}
    cats=table('categorias')
    assert cats[0]['grupo']=='Main Team' and cats[1]['modelo'].endswith('Reserves') and cats[12]['grupo']=='U18 Squad'
    for x in table('elenco'):
        fields=dict(_teamsListPtr=100,_clubsListPtr=200,OffsetClubID=20,OffsetPlayer=int(x['OffsetPlayer'],16))
        mem={104:1000,204:2000,1020:222,2020:111,1056:2000,3000:int(x['marcador'],16)}
        assert execute(c[971],1,fields,mem)==111
        assert execute(c[997],1,fields,mem)==222
        assert execute(c[787],3000,fields,mem)==(x['base']=='comum')
    matrix=table('funcional')
    assert Counter(x['build'] for x in matrix)=={str(v):62 for v in versoes}
    actual=Counter((x['build'],x['endereco'],x['bytes'],mode,pt) for x in matrix for mode,col in [('R','leituras'),('W','gravacoes')] for pt in x[col].split())
    assert actual==Counter((x['build'],x['endereco'],x['bytes'],x['modo'],x['rid']+'/'+x['IL']) for x in rows('club/operacoes'))
    assert sum(actual.values())==472
    assert all(x['bytes']=='1' for x in matrix if x['endereco']=='F+72')
    for start,result in [(100,50),(356,306),(-1,-206)]:
        mem=bytearray(struct.pack('<i',start))
        mem[0]=50
        assert struct.unpack('<i',mem)[0]==result
    bits=[int(x['indice']) for x in table('bits') if x['chave']]
    assert bits==[0,1,2,3,8,9,11]
    assert len(set(x['valor'] for x in table('combinacoes')))==128
    for x in table('combinacoes'):
        for val in [int(x['valor']),int(x['com_ocultos'])]:
            assert sum(int(pow(2.,i)) for i in bits if val>>i&1)==int(x['apos_219'])
    for n in (1144,1145,1146):
        assert [t[1] for t in c[n][-6:]]==['ldlen','conv.i4','ldc.i4.1','sub',c[n][-2][1],'ret']
        assert c[n][-2][1].startswith('blt')
    print('06.1 OK — 472 acessos, 256 códigos, 128 combinações e quatro perfis')
if __name__=='__main__':verify()
