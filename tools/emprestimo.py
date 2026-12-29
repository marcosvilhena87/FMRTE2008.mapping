"""Fase 04.7. Evidência estática do editor e RTTI da amostra 52395."""
import argparse,csv,hashlib,struct
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from playerinfo import versoes,idiomas
from memoria import rows
from atributos import numero

out=Path('player/emprestimo')
tag=22335388

def nativo(path):
    b=Path(path).read_bytes()
    sha=hashlib.sha256(b).hexdigest()
    assert sha=='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
    def u(i):return struct.unpack_from('<I',b,i)[0]
    pe=u(60)
    assert b[pe:pe+4]==b'PE\0\0'
    base=u(pe+52)
    sec=pe+24+struct.unpack_from('<H',b,pe+20)[0]
    sections={}
    for i in range(struct.unpack_from('<H',b,pe+6)[0]):
        j=sec+40*i
        sections[b[j:j+8].rstrip(b'\0')]=(base+u(j+12),u(j+16),u(j+20))
    def off(va):
        return next(f+va-v for v,size,f in sections.values() if v<=va<v+size)
    def ptr(va):return u(off(va))
    rs=sections[b'.rsrc']
    sig=b.index(bytes.fromhex('bd04effe00000100'),rs[2],rs[2]+rs[1])
    assert u(sig+8)==8<<16 and u(sig+12)==(2<<16)+52395
    col=ptr(tag-4)
    assert ptr(col)==ptr(col+4)==ptr(col+8)==0
    ch=ptr(col+16)
    assert ptr(ch+8)==3
    def name(td):
        p=off(td)+8
        return b[p:b.index(b'\0',p)].decode('ascii')
    hierarchy=[name(ptr(ptr(ptr(ch+12)+4*i))) for i in range(3)]
    assert hierarchy==[name(ptr(col+12)),'.?AVCONTRACT@@','.?AVPROPERTIED@@']
    assert hierarchy[0]=='.?AVLOAN_CONTRACT@@'
    start,length,_=sections[b'.text']
    assert all(start<=ptr(tag+4*i)<start+length for i in range(8))
    return [52395,sha,hex(base),hex(tag),hex(off(tag)),hex(col),hex(ptr(col+12)),hex(ch),*hierarchy]

def gerar(dest=out,original=None,fm=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    scope=sorted({4,5,7,110,114,116,126,131,266,267,270,279,280,281,282,283,284,
                  *range(328,338),*range(354,369),421,585,590,594,598,599,603,604,644,
                  *range(743,748),749,780,960,967,969,974,980,*range(991,995),996,
                  1093,1094,1095,1096,1097,1101,1146,1177,1183,1232,1405,1407,1409,1410,1411,1413})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
        for x in rows('player/contrato/idiomas'):
            if x['chave'] in ('2065','l214','l215','l216','l217','l218'):
                assert (pt[x['chave']],en[x['chave']])==(x['pt'],x['en'])
    if fm:
        tab('rtti','build sha256 base tabela arquivo localizador tipo hierarquia classe ancestral1 ancestral2',[nativo(fm)])
    assert [(n,i) for n,l in c.items() for i,o,a,s in l if a==str(tag)]==[(368,'IL_0023')]
    assert [n for n,l in c.items() for i,o,a,s in l if a==token(368)]==[747]
    assert [rid(a) for i,o,a,s in c[366] if o=='call']==[365]*4
    assert [rid(a) for i,o,a,s in c[996] if o=='call']==[991,992,993,994]
    for n in (991,992,993,994):
        assert any(a==token(967) for i,o,a,s in c[n])
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il.append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
    tab('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tab('metodos','rid token nome instrucoes listagem',([n,token(n),m[n]['nome'],len(c[n]),m[n]['arquivo']] for n in scope))
    tab('vinculos','rid IL opcode token simbolo',([n,i,o,a,s] for n,l in c.items() for i,o,a,s in l
        if any(x in s for x in ('LoanContract','::Loan','contractsInformation::currentL','::txtLoan','::grpEmprestimo','::getDirectLoan','::OffsetAgreedPrice'))))
    offset={a:numero(c[365][j-1]) for j,(i,o,a,s) in enumerate(c[365]) if o=='stsfld'}
    assert offset['0x04000180']==396
    ops=[]
    for ver,team in zip(versoes,(993,994,992,991)):
        for i,o,a,s in c[368]:
            if a==token(599):
                ops.append([ver,team,368,i,'R',{'IL_000A':'P+396','IL_0014':'raiz+4','IL_001E':'L+0'}[i],4,599,'resolução'])
        for x in rows('player/contrato/auditoria'):
            if x['rota']!='empréstimo' or x['build']!=str(ver):continue
            n=int(x['rid'])
            l=c[n]
            j=next(j for j,y in enumerate(l) if y[0]==x['IL_offset'])
            k=j+(2 if n==363 else 4)
            d=offset[l[j][2]]
            assert str(d)==x['delta_C'] and l[k][0]==x['IL_chamada']
            fn=rid(l[k][2])
            assert fn==int(x['auxiliar'])
            ops.append([ver,team,n,l[k][0],x['sentido'],'L+'+str(d),{598:2,599:4,603:4,604:2}[fn],fn,x['campo']])
    tab('auditoria','build init_teams rid IL sentido endereço bytes auxiliar papel',ops)
    print(len(scope),len(il),len(ops))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2)
    p.add_argument('--fm')
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
