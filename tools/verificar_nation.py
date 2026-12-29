"""Conferência offline de Nation e teste dos RIDs 540 e 541."""
from nation import *
from tempfile import TemporaryDirectory
from collections import Counter
def table(name):return list(rows('nation/'+name))

def run(code,fields,obj,mem):
    st=[]
    writes=[]
    for i,o,a,s in code:
        if o=='ldarg.0':st.append(obj)
        elif o=='ldarg.1':st.append(1000)
        elif o=='ldsfld':st.append(fields[s])
        elif o=='ldfld':st.append(st.pop()[s])
        elif o=='stfld':
            v=st.pop()
            st.pop()[s]=v
        elif o=='add':st.append(st.pop()+st.pop())
        elif o=='pop':assert st.pop() is False
        elif o=='call':
            r=rid(a)
            if r in (597,598,599,980):st.append(mem[st.pop()])
            else:
                assert r in (604,605)
                val,addr=st.pop(),st.pop()
                writes.append((i,addr,r))
                mem[addr]=val
                st.append(False)
        elif o=='ret':assert not st
        else:raise AssertionError(o)
    return writes

def verify():
    m,c=load()
    with TemporaryDirectory() as d:
        gerar(Path(d))
        for p in Path(d).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes(),p
    assert len(table('vinculos'))==10 and len(table('categorias'))==6
    assert len(table('elenco'))==148
    for n in [588,90,100]:
        assert not any(a==token(n) for code in c.values() for i,o,a,s in code)
    for k,v in enumerate(versoes):
        off={s:numero(c[504][j-1]) for j,(i,o,a,s) in enumerate(c[504]) if o=='stsfld'}
        ops=[x for x in table('operacoes') if x['build']==str(v)]
        assert Counter(x['modo'] for x in ops)=={'R':62,'W':14}
        assert len({(x['rid'],x['IL']) for x in ops})==76
        for x in ops:
            assert next(t[2] for t in c[int(x['rid'])] if t[0]==x['IL'])==token(int(x['funcao']))
        obj={}
        mem={1020:9999,1040:'Brasil',1244:1,1245:2,1246:4,1247:19,1248:77,1249:13,1268:8123}
        run(c[540],off,obj,mem)
        for x in table('funcional'):
            if x['build']!=str(v):continue
            key='FMRTE.GameClasses.NationInformation::nation'+x['propriedade'][6:]
            addr=1000+int(x['origem'][2:])
            assert obj[key]==mem[addr]
            obj[key]=0
            for op in ('leitura','gravação'):
                if not x[op]:continue
                method,il=x[op].split('/')
                if addr==1040:assert next(t[2] for t in c[540] if t[0]==il)==token(980)
                else:assert any(t['rid']==method and t['IL']==il and t['endereco']==x['origem'] for t in ops)
        writes=run(c[541],off,obj,mem)
        assert [addr for _,addr,_ in writes]==[1244,1249,1245,1246,1247,1268]
        assert mem[1020]==9999 and mem[1040]=='Brasil' and mem[1248]==77
        assert all(mem[x]==0 for i,x,r in writes)
        assert [r for i,x,r in writes]==[605]*5+[604]
    print('Nation OK. Quatro perfis, 304 operações e 148 leituras no caminho de elenco.')
if __name__=='__main__':verify()
