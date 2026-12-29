"""Reprodução estática e simulação CIL restrita a buffers locais."""
from hibridos import gerar,Path,out,rows,load,offsets,numero,versoes,token,rid
from collections import Counter
from tempfile import TemporaryDirectory

with TemporaryDirectory() as tmp:
    gerar(Path(tmp))
    for path in out.glob('*.csv'):
        if path.stem not in ('heranca','tabelas'):
            assert path.read_bytes()==(Path(tmp)/path.name).read_bytes()
def tabela(s):return list(rows('player/hibridos/'+s))
m,c=load()
a=tabela('auditoria')
assert len(a)==1712
assert len(tabela('controles'))==40
assert all(x['controle']=='txtStaff'+x['propriedade'] for x in tabela('controles'))
assert len(tabela('tabelas'))==27
h=[x for x in tabela('heranca') if x['classe']=='ACTUAL_PLAYER_AND_NON_PLAYER']
assert len(h)==47
for name,d in [('PERSON',292),('ACTUAL_PLAYER',0),('ACTUAL_NON_PLAYER',232),('ACTUAL_PERSON',328)]:
    assert {int(x['inicio']) for x in h if x['base']==name}=={d}
assert [x[1] for x in c[1233] if x[0]=='IL_02C4']==['ret']
assert next(x[2] for x in c[1233] if x[1]=='switch').split(', ')[1]=='IL_02C4'
assert next(x[2] for x in c[1232] if x[1]=='switch').split(', ')[1]=='IL_0027'
assert next(x[2] for x in c[1232] if x[0]=='IL_0095')=='IL_0214'
assert next(x[2] for x in c[747] if x[0]=='IL_0118')=='0x040002E4'
assert [x[3] for x in c[110] if 'IL_0457'<=x[0]<'IL_0584' and x[1]=='ldstr'][::2]==[
    "'playerAndStaffDetails'","'staffAttributes'","'playerAndStaffAttributes'","'playerAndStaffPositions'",
    "'playerStaffPrefMoves'","'staffContract'","'playerAndStaffRelations'"]
assert all(x[2] not in [token(749),token(716)] for x in c[1124])
assert not any(o=='ldsfld' and 'PlayerCoach' in s and 'Nasc' in s for l in c.values() for i,o,ar,s in l)

def executar(n,p,mem,obj,falha=None):
    pilha=[]
    pop=pilha.pop
    for i,o,arg,s in c[n]:
        if o=='ldarg.0':pilha.append(obj)
        elif o=='ldarg.1':pilha.append(100)
        elif o=='ldsfld':pilha.append(p[arg][0])
        elif o=='ldfld':pilha.append(pop()[arg])
        elif o=='stfld':
            v=pop()
            pop()[arg]=v
        elif o=='add':pilha.append(pop()+pop())
        elif o=='call':
            if arg==token(597):pilha.append(mem[pop()])
            elif arg==token(605):
                v=pop()
                dest=pop()
                if dest!=falha:mem[dest]=v
                pilha.append(int(dest!=falha))
            else:raise AssertionError(s)
        elif o=='pop':pop()
        elif o=='ret':assert not pilha
        else:raise AssertionError(o)

for k,v in enumerate(versoes):
    dados=[x for x in a if int(x['build'])==v]
    assert Counter(x['sentido'] for x in dados)=={'R':229,'W':199}
    for x in dados:
        if x['sentido']=='W':
            l=c[int(x['rid'])]
            j=next(j for j,y in enumerate(l) if y[0]==x['IL'])
            assert l[j+1][1]=='pop'
    pares=[x for x in tabela('pares') if int(x['build'])==v]
    assert Counter(int(x['diferenca']) for x in pares if x['diferenca'])=={236:4,1:1,-1:1,0:193}
    assert Counter(int(x['diferenca']) for x in tabela('comparacao') if int(x['build'])==v)=={292:14,236:6}
    for chave in ('Contrato','Personalidade'):
        def ops(classe):return [(x['campo'],x['base'],x['delta'],x['sentido']) for x in dados if x['grupo']==chave+' '+classe]
        assert ops('Player')==ops('Coach')
    p=offsets(c,k)
    assert p['0x04000309'][0]-p['0x04000308'][0]==292
    assert p['0x04000560'][0]==[22721572,22882132,22977756,22977772][k]
    assert {int(x['delta']) for x in dados if x['grupo']=='Coach' and x['campo'] in ['ca','pa','homeRep','curRep','worldRep']}=={-38,-36,-44,-42,-40}
    for pattern in (0,1,20,255):
        mem=bytearray([170]*200)
        mem[128:168]=bytes((pattern+j)%256 for j in range(40))
        obj={}
        executar(1315,p,mem,obj)
        for x in tabela('controles'):
            item=next(y for y in dados if y['grupo']=='CoachAttributes' and y['campo']==x['campo'] and y['sentido']=='R')
            j=next(j for j,y in enumerate(c[1315]) if y[0]==item['IL'])
            assert obj[c[1315][j+1][2]]==mem[100+int(item['delta'])]
        for fail in [None,*range(128,168)]:
            buf=bytearray([170]*200)
            executar(1316,p,buf,obj,fail)
            expected=mem[:]
            if fail is not None:expected[fail]=170
            assert buf==expected
print('OK. 4 perfis, 16 ciclos, 640 falhas de byte, 27 tabelas, 47 entradas do híbrido.')
