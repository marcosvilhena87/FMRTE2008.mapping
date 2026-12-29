"""Testes estáticos e execução simbólica das atribuições de 1085."""
from coletivas import *
from tempfile import TemporaryDirectory
from collections import Counter
m,c=load()
def tabela(n):return list(rows('player/coletivas/'+n))
with TemporaryDirectory() as d:
    gerar(Path(d))
    for f in Path(d).glob('*.csv'):assert f.read_bytes()==(out/f.name).read_bytes(),f
assert len(tabela('idiomas'))==30 and len(tabela('eventos'))==10
assert [x['atribuicoes'] for x in tabela('exclusoes')]==[x['atribuicoes_RID1085'] for x in rows('player/clonagem')]
for v in versoes:
    a=[x for x in tabela('gravacoes') if int(x['build'])==v]
    assert len(a)==131 and Counter(x['alvo_clone'] for x in a)=={'origem':18,'destino':113}
    assert {x["campo"] for x in a if x["endereco"]!=x["endereco_R"]}=={"NewPosAtcMidCenter","NewPosAtcMidRight"}
    assert [sum(x[k]!='reenvio' for x in a) for k in ('curar','suspensao','inspirar')]==[1,1,5]
    assert Counter(int(x['exclusao']) for x in a if x['exclusao'])==dict(enumerate([2,1,1,2,8,54,25,1,1,1,1,1,1,1,1]))
    assert len({(x['RID'],x['IL']) for x in a})==131
for n in (1144,1145,1146):
    ops=[o for i,o,a,s in c[n]]
    assert ops[-6:-2]==['ldlen','conv.i4','ldc.i4.1','sub'] and ops[-2].startswith('blt')
    assert sum(a==token(749) for i,o,a,s in c[n])==1
    for size in range(256):
        # Interpreta o teste de continuação sobre vetores densos.
        indices=[]
        for j in range(size+1):
            if j>=size-numero(c[n][-4]):break
            indices.append(j)
        assert indices==list(range(max(0,size-1)))
assert [o for i,o,a,s in c[1141]][-4:]==['ldlen','conv.i4','blt','ret']
assert [a for i,o,a,s in c[1085] if o=='newobj']==[token(744)]*2
assert not any('Relations' in s for i,o,a,s in c[749])
assert [i for i,o,a,s in c[749] if a==token(357)]==['IL_00BC','IL_00CF']
groups=['FirstNamePointer SecondNamePointer','CommonNamePointer','NationID NationPointer','DiaMesNasc AnoNasc','Personality','Attributes','Positions','Value','AskValue','IntCaps','IntGoals','SubCaps','SubGoals','Altura','Peso']
def player(tag):
    obj={'Pointer':tag,'Contract':tag,'Loan':tag,'Relations':tag}
    info=obj['Information']={'pointer':tag}
    for j,g in enumerate(groups):
        for k in g.split():
            if 4<=j<=6:obj[k]={'Pointer':tag,'pointer':tag,'value':tag}
            else:(obj if j<3 else info)[k]=tag
    return obj
def block(start,end):
    return [(o,s.split('::')[-1]) for i,o,a,s in c[1085] if start<=i<end]
setup=block('IL_0041','IL_00FC')
cases=[block(x['inicio1085'],x['limite_exclusivo']) for x in tabela('exclusoes')]
def execute(code,loc,ui):
    stack=[]
    for o,k in code:
        if o.startswith('br'):break
        if o=='ldarg.0':stack.append(ui)
        elif o=='ldloc.3':stack.append(loc[3])
        elif o=='ldloc.2':stack.append(loc[2])
        elif o=='stloc.3':loc[3]=stack.pop()
        elif o=='ldfld':stack.append(stack.pop()[k])
        elif o=='stfld':
            value=stack.pop()
            stack.pop()[k]=value
        elif o=='callvirt' and k.startswith('get_'):stack.append(stack.pop()[k[4:]])
        elif o=='callvirt' and k.startswith('set_'):
            value=stack.pop()
            stack.pop()[k[4:]]=value
        else:raise ValueError((o,k))
    assert not stack
def clone(src,dst,mask):
    loc={2:player(dst)}
    execute(setup,loc,{'currentP':src})
    for j,code in enumerate(cases):
        if mask>>j&1:execute(code,loc,{})
    assert loc[3] is src
    assert src['Contract']==src['Loan']=='S' and src['Relations']==src['Pointer']==dst
    for key,ptr in [('Information','pointer'),('Attributes','pointer'),('Positions','Pointer'),('Personality','Pointer')]:
        assert src[key][ptr]==dst
for mask in range(1<<15):
    src=player('S')
    clone(src,'D',mask)
    for j,g in enumerate(groups):
        for k in g.split():
            obj=src if j<3 or 4<=j<=6 else src['Information']
            actual=obj[k]['value'] if 4<=j<=6 else obj[k]
            assert actual==('D' if mask>>j&1 else 'S')
src=player('S')
clone(src,'A',32767)
clone(src,'B',0)
assert src['Attributes']['value']==src['Information']['Peso']==src['CommonNamePointer']=='A'
assert src['Pointer']=='B'
print('OK. 32768 máscaras, reutilização A/B, 768 limites e 524 gravações projetadas.')
