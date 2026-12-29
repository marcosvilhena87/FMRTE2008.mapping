"""Fase 04.10. Evidência estática do editor e RTTI da amostra 52395."""
import argparse,csv,hashlib,struct
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from playerinfo import versoes,idiomas
from memoria import rows
from atributos import numero

out=Path('player/identidade')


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
    def nome(td):
        j=off(td)+8
        return b[j:b.index(b'\0',j)].decode('ascii')
    for v,esperado,store in [(22721556,'ACTUAL_PLAYER',0xcba025),
        (22977756,'ACTUAL_PLAYER_AND_NON_PLAYER',0xd2a785),(22742756,'ACTUAL_NON_PLAYER',0xce5ae1),
        (0x1596a5c,'PERSON_FIRST_NAME',0),(0x1596b34,'PERSON_SECOND_NAME',0),
        (0x1596c0c,'PERSON_COMMON_NAME',0),(0x150ff24,'PERSON_NAME',0)]:
        col=ptr(v-4)
        assert nome(ptr(col+12))=='.?AV'+esperado+'@@'
        h=ptr(col+16)
        bases=[ptr(ptr(h+12)+4*i) for i in range(ptr(h+8))]
        parent='PERSON' if store else 'PERSON_NAME'
        d=next(x for x in bases if nome(ptr(x))=='.?AV'+parent+'@@')
        delta=struct.unpack_from('<iii',b,off(d)+8)
        vb=0
        if store:
            assert delta==(0,4,4)
            assert b[off(store):off(store)+3].hex()=='c74604'
            vb=ptr(store+3)
            ajuste=4+ptr(vb+4)
            assert ajuste==(236 if v==22721556 else ptr(col+4))
        else:
            assert delta==(0,-1,0)
            ajuste=0
        yield [52395,esperado,hex(v),hex(col),ptr(col+4),parent,hex(store) if store else '',hex(vb) if vb else '',ajuste]

def selecao(c,n,k):
    at=next(a for i,o,a,s in c[n] if o=='switch')[1:-1].split(', ')[k]
    return rid(next(x[2] for x in c[n] if x[0]==at))

def offsets(c,k):
    result={}
    for n in (selecao(c,758,k),selecao(c,1175,k),selecao(c,996,k)):
        for j,(i,o,a,s) in enumerate(c[n]):
            if o=='stsfld' and c[n][j-1][1].startswith('ldc.i4'):
                result[a]=(numero(c[n][j-1]),n,i)
    return result
def gerar(dest=out,original=None,fm=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    scope=sorted({4,5,7,20,92,93,94,95,104,106,110,116,129,131,397,398,399,*range(416,424),
        *range(482,499),509,512,585,586,587,594,595,599,603,627,*range(721,751),*range(754,782),
        960,967,974,980,987,*range(991,995),996,999,1000,1001,1004,*range(1080,1087),
        1144,1145,1146,*range(1170,1190),1231,1232,1233,1405,1407,1409,1410,1411,1413})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
        from tools.cil import CILReader
        t=CILReader.from_file(Path(root)/'FMRTE.exe').tables
        assert t.metadata.user_string(0x8d42)==chr(92)+'b'
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/identidade/idiomas')} for k in ('pt','en')]
    if fm:tab('nativo','build classe tabela localizador delta_tabela base instrucao vbtable delta_base',nativo(fm))
    tab('idiomas','chave pt en',([k,pt[k],en[k]] for k in ('l120','l121','l122','l123','searchFirstName','searchNames','5005','5006','5007')))
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il.append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
    tab('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tab('metodos','rid token nome instrucoes listagem',([n,token(n),m[n]['nome'],len(c[n]),m[n]['arquivo']] for n in scope))
    tab('referencias','rid IL opcode token simbolo',([n,i,o,a,s] for n,l in c.items() for i,o,a,s in l if any(k in s.lower() for k in ('firstname','firsname','lastname','secondname','commonname','nationpointer','playerid','player::nationid','::reloadplayernames')) or a==token(749)))
    tab('eventos','IL controle handler inscricao',([i,c[397][j-2][3],rid(a),c[397][j+2][0]] for j,(i,o,a,s) in enumerate(c[397]) if o=='ldftn' and a in map(token,(416,417,418))))
    audit=[]
    perf=[]
    for k,ver in enumerate(versoes):
        p=offsets(c,k)
        perf.append([ver,selecao(c,758,k),selecao(c,1175,k),selecao(c,996,k),*[p[f'0x0400{x:04X}'][0] for x in (0x366,0x560,0x3f2,0x2f2,0x2ef)]])
        for route in ('Player','Player híbrido','Coach híbrido'):
            def op(n,at,label):
                l=c[n]
                j=next(j for j,x in enumerate(l) if x[0]=='IL_'+at)
                f=rid(l[j][2])
                assert f in (599,603)
                x=next(x for x in reversed(l[:j]) if x[1]=='ldsfld')
                d,init,il0=p[x[2]]
                audit.append([ver,route,label,'W' if f==603 else 'R',d,4,n,l[j][0],f,x[2],init,il0])
            fields=['primeiro','sobrenome','comum','país']
            if route!='Coach híbrido':
                op(747,'007C','ID preliminar')
                if route=='Player':
                    for j in range(3):op(761+j,'0012',fields[j])
                    op(747,'023E','ID temporário em nationPointer')
                    op(747,'0250','país')
                else:
                    for at,key in zip(('01BE','01D0','01E2','01F4','0206'),['ID']+fields):op(747,at,key)
                for at,key in zip(('00E6','00FE','0116','012E'),fields):op(749,at,key)
            else:
                for at,key in zip(('0252','0264','0276','0288','029A'),['ID']+fields):op(1232,at,key)
                for at,key in zip(('004B','0063','007B','0093'),fields):op(1233,at,key)
    tab('perfis','build players persons teams jogador híbrido seleção ajuste nome',perf)
    tab('auditoria','build rota campo sentido delta_P bytes rid IL auxiliar token_offset init IL_init',audit)
    cadeias=[]
    for ver in versoes:
        for rota,n in [('carga',747),('recarga',748)]:
            origens=[i for i,o,a,s in c[n] if a==token(771)]
            assert len(origens)==3
            for field,site in zip(fields,origens):
                for i,o,a,s in c[771]:
                    if a in (token(599),token(594)):
                        cadeias.append([ver,rota,field,n,site,771,i,rid(a),{'IL_000F':'N+36','IL_001A':'D(N+36)+8','IL_0021':'texto UTF-16LE'}[i]])
        for j,field in enumerate(fields[:3]):
            for n in (765+j,):
                site=next(i for i,o,a,s in c[n] if a==token(770))
                for i,o,a,s in c[770]:
                    if a in (token(599),token(595)):
                        cadeias.append([ver,'busca específica',field,n,site,770,i,rid(a),{'IL_000B':'N+36','IL_0016':'D(N+36)+8','IL_001E':'prefixo UTF-16LE'}[i]])
    tab('cadeias','build fluxo campo rid IL rotina IL_rotina auxiliar origem',cadeias)
    print(len(scope),len(il),len(audit))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2)
    p.add_argument('--fm')
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
