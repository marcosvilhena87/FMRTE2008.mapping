"""Fase 04.9. Evidência estática do editor e RTTI da amostra 52395."""
import argparse,csv,hashlib,struct
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from playerinfo import versoes,idiomas
from memoria import rows
from atributos import numero

out=Path('player/lesoes')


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
    def data(va,n):
        p=off(va)
        return b[p:p+n]
    def tipo(v):
        col=ptr(v-4)
        assert ptr(col)==0
        td=ptr(col+12)
        return b[off(td)+8:].split(b'\0',1)[0].decode('ascii')
    assert tipo(22721556)=='.?AVACTUAL_PLAYER@@'
    assert 0xcb4b2f+ptr(0xcb4b2b)==0xd21300 and data(0xcb4b3b,3).hex()=='894630'
    assert data(0xd21300,4).hex()=='8bc133c9'
    for k,t,d,addr,loop,editor in [
        ('lesão','INJURY',12,0xd2130a,0xd21060,22976600),
        ('suspensão','BAN',24,0xd21317,0xd21100,22976660)]:
        assert data(addr-6,9)==bytes([0x89,0x48,d+4,0x88,0x48,d+8,0xc7,0x40,d])
        v=ptr(addr+3)
        assert tipo(v)=='.?AV?$DEL_ARRAY@PAVPLAYER_'+t+'@@D@@'
        assert data(loop,3).hex()=='8b5604' and data(loop+17,3).hex()=='8a4608'
        assert data(loop+22,3).hex()=='3ad87c'
        assert v+16==editor
        yield [52395,k,hex(addr),d,d+4,d+8,tipo(v),hex(v),hex(editor),editor-v,hex(loop),b.count(struct.pack('<I',editor))]

def perfil(c,n):
    return {a:numero(c[n][j-1]) for j,(i,o,a,s) in enumerate(c[n]) if o=='stsfld' and '0x04000361'<=a<='0x04000366'}

def gerar(dest=out,original=None,fm=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    scope=sorted({4,5,7,20,110,116,120,129,131,397,398,420,421,422,423,424,425,585,587,597,599,605,627,
        *range(717,721),744,745,746,747,749,754,755,756,758,780,787,856,857,958,959,960,
        991,992,993,994,996,999,1052,1053,1077,1078,1085,*range(1136,1147),1183,1405,1407,1409,1410,1411,1412})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
        from tools.cil import CILReader
        t=CILReader.from_file(Path(root)/'FMRTE.exe').tables
        assert t.resolve(t.row('MemberRef',0x25f),'Signature').hex()=='00011d0506'
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/lesoes/idiomas')} for k in ('pt','en')]
    if fm:
        tab('nativo','build estado instrucao delta_tabela delta_vetor delta_contagem RTTI tabela editor diferenca laco ocorrencias_literais_editor',nativo(fm))
    tab('idiomas','chave pt en',([k,pt[k],en[k]] for k in ('9700','9701','btnHealAll','btnUnbanAll','label53')))
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il.append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
    tab('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tab('metodos','rid token nome instrucoes listagem',([n,token(n),m[n]['nome'],len(c[n]),m[n]['arquivo']] for n in scope))
    tab('referencias','rid IL opcode token simbolo',([n,i,o,a,s] for n,l in c.items() for i,o,a,s in l if any(k in s.lower() for k in ('isinjured','isbaned','chk_ban','chk_injury','playerban','playerinjury','btnhealall','btnunbanall')) or a==token(749)))
    tab('eventos','rid IL controle handler inscricao',([n,i,c[n][j-2][3],rid(a),c[n][j+2][0]] for n in (397,1136) for j,(i,o,a,s) in enumerate(c[n]) if o=='ldftn' and rid(a) in (424,425,1144,1145)))
    audit=[]
    profiles=[]
    switch=next(x[2] for x in c[758] if x[1]=='switch')[1:-1].split(', ')
    for build,at in zip(versoes,switch):
        init=rid(next(x[2] for x in c[758] if x[0]==at))
        p=perfil(c,init)
        root,ban,inj,db,di,player=[p[token_] for token_ in ('0x04000361','0x04000362','0x04000363','0x04000364','0x04000365','0x04000366')]
        profiles.append([build,at,init,root,ban,inj,db,di,player])
        for rota in ('jogador','jogador-técnico'):
            for n in (747,749):
                calls=[x for x in c[n] if x[0]<'IL_0062' and x[1]=='call']
                for (i,o,a,s),addr,cond in zip(calls,[f'P+{root}',f'B+{db-8}',f'B+{db}',f'B+{di-8}',f'B+{di}'],['','',ban,'',inj]):
                    f=rid(a)
                    audit.append([build,rota,n,i,'W' if f==605 else 'R',addr,4 if f==599 else 1,f,cond])
    tab('perfis','build IL758 init raiz ban lesao delta_ban delta_lesao jogador',profiles)
    tab('auditoria','build rota rid IL sentido endereco bytes auxiliar marcador_exigido',audit)
    print(len(scope),len(il),len(audit))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2)
    p.add_argument('--fm')
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
