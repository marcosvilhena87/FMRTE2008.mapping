"""Regressão offline. Interpreta os quatro gravadores com objetos sintéticos."""
from club import *
from tempfile import TemporaryDirectory
from collections import Counter

def table(n):return list(rows('club/'+n))

def simular(c,n,off,ops,finance):
    obj=dict(pointer={1054:1000,1060:4000,1076:3000}.get(n),teamPointer=2000,
             Stadium=True,Affiliations=True,Finances=finance,_morale=17)
    st=[]
    calls=[]
    skip=''
    for i,o,a,s in c[n]:
        if skip and skip!=i:continue
        skip=''
        f=s.split('::')[-1]
        if o=='ldarg.0':st.append(obj)
        elif o=='ldfld':st.append(st.pop().get(f,f))
        elif o=='stfld':
            value=st.pop()
            st.pop()[f]=value
        elif o=='ldsfld':st.append(off[s])
        elif o=='stloc.0':local=st.pop()
        elif o=='ldloc.0':st.append(local)
        elif o=='add':st.append(st.pop()+st.pop())
        elif o=='pop':st.pop()
        elif o=='brfalse.s':
            if not st.pop():skip=a
        elif o=='callvirt':
            assert st.pop()
            calls.append(rid(a))
        elif o=='call' and f=='get_Pointer':
            st.pop()
            st.append(5000)
        elif o=='call':
            row=ops[n,i]
            if row['modo']=='W':
                value=st.pop()
                if row['endereco']=='C+232':assert value==9
            addr=st.pop()
            base,delta=row['endereco'].split('+')
            assert addr==1000*' CTSAF'.index(base)+int(delta)
            st.append(9 if row['modo']=='R' else False)
        elif o=='ret':assert not st
        else:raise AssertionError((n,i,o))
    assert calls==([1076,1057]+([1023] if finance else []) if n==1054 else [])

def verificar():
    with TemporaryDirectory() as tmp:
        gerar(Path(tmp))
        for p in Path(tmp).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes(),p
    m,c=load()
    assert len(table('eventos'))==52 and len(table('vinculos'))==19
    assert sum(int(r['instrucoes']) for r in table('metodos'))==sum(len(table('cil'+str(i))) for i in range(3))
    for v in map(str,versoes):
        off={x['campo']:int(x['decimal']) for x in table('offsets') if x['build']==v}
        ops={(int(x['rid']),x['IL']):x for x in table('operacoes') if x['build']==v}
        assert Counter(x['modo'] for x in ops.values())=={'R':90,'W':28}
        loads={(x['endereco'],x['bytes']) for x in ops.values() if x['modo']=='R'}
        for (n,i),x in ops.items():
            if x['modo']=='W':
                assert (x['endereco'],x['bytes']) in loads and x['seguinte']=='pop'
                assert x['endereco']!='F+192'
        assert ('F+192','4') in loads
        for n in [1054,1060,1076,1023]:
            for finance in (True,False):simular(c,n,off,ops,finance)
    profile=table('perfis')[2]
    for x in table('tabelas'):
        if x['delta']=='0' and x['classe'] in profile:assert profile[x['classe']]==x['tabela']
    assert sum(int(x['mascara'],16) for x in table('rotulos') if x['mascara'])==0xb0f
    print('Club e Team conferidos em quatro perfis.')
if __name__=='__main__':verificar()
