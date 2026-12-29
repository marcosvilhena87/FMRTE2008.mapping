"""Testes offline. Executa os trechos de acesso à nacionalidade sobre memória sintética."""
from consolidar_nation import *
from tempfile import TemporaryDirectory
def run(code,start,end,fields,obj,mem):
    stack=[]
    access=[]
    for i,o,a,s in code:
        if not start<=i<=end:continue
        key=s.split('::')[-1]
        if o=='ldarg.0':stack.append(obj)
        elif o=='ldarg.1':stack.append(obj['pointer'])
        elif o=='ldsfld':stack.append(fields[key])
        elif o=='ldfld':stack.append(stack.pop()[key])
        elif o=='stfld':
            value=stack.pop()
            stack.pop()[key]=value
        elif o=='add':stack.append(stack.pop()+stack.pop())
        elif o=='call' and a==token(599):
            address=stack.pop()
            stack.append(mem[address])
            access.append(address)
        elif o=='call' and a==token(603):
            val,address=stack.pop(),stack.pop()
            mem[address]=val
            stack.append(False)
            access.append(address)
        elif o=='pop':assert stack.pop() is False
        else:raise AssertionError((i,o))
    assert not stack and len(access)==1
    return access[0]

def verify():
    m,c=load()
    with TemporaryDirectory() as td:
        gerar(Path(td))
        for p in Path(td).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes()
    matrix=table('consolidacao/funcional')
    assert len(matrix)==len({(x['build'],x['rid'],x['IL']) for x in matrix})==448
    for v in versoes:
        part=[x for x in matrix if int(x['build'])==v]
        assert Counter(x['modo'] for x in part)=={'R':98,'W':14}
        assert sum(bool(x['via_Club']) for x in part)==37
        assert sum(bool(x['principal']) for x in part)==76
        assert {x['rid'] for x in part if x['modo']=='W'}=={'541','1076','749','1233'}
        assert not any(x['via_Club'] and x['modo']=='W' for x in part)
        assert sum(x['editor']=='Desconhecida' for x in table('consolidacao/categorias') if int(x['build'])==v)==249
    for row in table('consolidacao/nacionalidade'):
        player=row['modelo']=='Player'
        hybrid=row['subtipo']=='híbrido'
        obj={'pointer':1000}
        mem={1080:21,1316:42}
        fields={'OffsetCoachNationPTR':80,'OffsetNationPtr':316}
        if player:
            begin,end=('IL_01FE','IL_020B') if hybrid else ('IL_0248','IL_0255')
            r=run(c[747],begin,end,fields,obj,mem)
            assert obj['nationPointer']==mem[r]
            obj['nationPointer']=99
            w=run(c[749],'IL_011C','IL_0133',fields,obj,mem)
        else:
            r=run(c[1232],'IL_0292','IL_029F',fields,obj,mem)
            assert obj['nationPTR']==mem[r]
            obj['nationPTR']=99
            w=run(c[1233],'IL_0081','IL_0098',fields,obj,mem)
        assert (r-1000,w-1000)==(int(row['leitura']),int(row['escrita']))
        assert (mem[r]!=99)==(player and hybrid)
    assert next(x[2] for x in c[1138] if x[0]=='IL_0019')==token(1052)
    assert next(x[2] for x in c[1053] if x[0]=='IL_00A0')==token(599)
    assert not any(x[2]==token(1054) for n in [519,520,1138,1144,1145,1146,1162] for x in c[n])
    assert [x[2] for x in c[520] if x[1]=='callvirt']==[token(541),token(1076)]
    # Duas projeções incompatíveis dos mesmos bytes.
    buf=bytearray(320)
    buf[244:252]=bytes([1,2,3,17,85,12,0,0])
    assert struct.unpack_from('<II',buf,244)==(0x11030201,0x0c55)
    assert struct.unpack_from('<I',buf,248)[0]!=buf[248]
    assert sum(1 for n in range(256) if (n>0)!=(0<n<200))==56
    print('07.1 OK. Matriz, modelos de nacionalidade, categorias e sobreposições.')
if __name__=='__main__':verify()
