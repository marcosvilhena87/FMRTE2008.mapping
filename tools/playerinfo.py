"""Fase 04.1. Extração de PlayerInfo e consumidores a partir da imagem original."""
import argparse
import csv
import hashlib
from pathlib import Path
from xml.etree import ElementTree as ET
from memoria import rows
from inicializacao import load, read, rid, token, check_image

out=Path('player/info')
builds=('v800','v801','v802a','v802b')
versoes=(44497,48774,52395,52512)
tipo='0x0200002E'


def idiomas(root):
    result=[]
    for nome,sha in [('portugues','1e190b3f6695b92e91a701f1b3c59530fda083bc'),
                     ('english','b0824c3895cd0bb4393ec82eb2a150e3692af5bb')]:
        data=(Path(root)/'Languages'/(nome+'.xml')).read_bytes()
        assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==sha
        result.append({x.get('key'):''.join(x.itertext()).strip()
                       for x in ET.fromstring(data).iter('DictionaryEntry')})
    return result


def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tabela(nome,colunas,dados):
        with (dest/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    base={n for n in m if m[n]['titular']==tipo}
    diretos={n for n in m if any('PlayerInfo::' in x[3] for x in c[n])}-base
    scope=sorted(base|diretos|set(range(8,31))|set(range(396,426))|
                 {131,641,644,645,1093,1094,1095,1096,1097,1099,1101,597,598,599,601,602,603,604,605,
                  *range(1405,1414),*range(1123,1131)})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        from tools.cil import CILReader
        reader=CILReader.from_file(Path(root)/'FMRTE.exe')
        t=reader.tables
        moedas={}
        for x in t.rows('Constant'):
            p=t.resolve(x,'Parent')
            if p.token in reader.owners and reader.owners[p.token].rid==43:
                moedas[t.resolve(p,'Name')]=int.from_bytes(t.resolve(x,'Value'),'little')
        assert moedas=={'Euro':0,'Pound':1,'Dollar':2}
        pt,en=idiomas(root)
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/info/movimentos')} for k in ('pt','en')]
    blocos={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    met={rid(x['token']):x for x in rows('inventario/metodos')}
    il=[]
    refs=[]
    eventos=[]
    for n in scope:
        for i,(at,o,a,s) in enumerate(c[n]):
            if (n,at) in blocos:
                b=blocos[n,at]
            il.append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if b['ultima']==at else ''])
            if 'PlayerInfo::' in s and n not in base:
                refs.append([n,m[n]['nome'],at,o,a,s])
            if n in (397,9) and o=='ldftn':
                eventos.append([n,at,c[n][i-2][3].split('::')[-1],c[n][i+2][3].split('::')[-1],rid(a),s])
    tabela('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tabela('metodos','rid token nome assinatura acesso instrucoes listagem',
        ([n,token(n),m[n]['nome'],met[n]['assinatura'],met[n]['acesso'],len(c[n]),m[n]['arquivo']] for n in scope))
    tabela('consumidores','rid metodo IL opcode token membro',refs)
    tabela('eventos','origem IL controle evento rid metodo',eventos)
    campos={x['token']:x for x in rows('inventario/campos') if x['titular']==tipo}
    props={}
    for x in rows('inventario/propriedades'):
        if x['titular']!=tipo:
            continue
        acc=dict(y.split('=') for y in x['acessores'].split())
        g,w=rid(acc['get']),rid(acc['set'])
        t=c[g][1][2]
        assert t==c[w][2][2] and campos[t]['tipo_ou_base']==x['tipo_ou_base']
        props[t]=(x['nome'],x['token'],g,w)
    vinc={x['propriedade']:x for x in rows('player/vinculos') if x['classe']=='PlayerInfo'}
    manual={'Value':'txtValue','AskValue':'txtAskValue','DiaMesNasc':'txtPlayerDOB',
            'AnoNasc':'txtPlayerDOB','PrefMoves':'chkPlayersPrefMoves'}
    offsets={x['campo']:x for x in rows('memoria/offsets')}
    acesso={}
    for n in (715,716):
        for i,(at,o,a,s) in enumerate(c[n]):
            if o!='ldsfld':
                continue
            k=i+(2 if n==715 else 4)
            t=c[n][k+1 if n==715 else k-1][2]
            assert t in props and c[n][k][1]=='call'
            if n==716:
                assert c[n][k+1][1]=='pop'
            lado='híbrido' if at<('IL_017C' if n==715 else 'IL_01ED') else 'jogador'
            assert (lado,t,n) not in acesso
            acesso[lado,t,n]=(a,at,c[n][k][0],rid(c[n][k][2]))
    matriz=[]
    por_build=[]
    for t,(prop,ptok,g,w) in props.items():
        ctrl=vinc[prop]['controle'] if prop in vinc else manual[prop]
        for lado in ('jogador','híbrido'):
            a,ilr,le,r=acesso[lado,t,715]
            b,ilw,gr,s=acesso[lado,t,716]
            assert a==b
            x=offsets[a]
            typ=campos[t]['tipo_ou_base']
            assert (r,s)=={'uint8':(597,605),'int16':(598,604),'int32':(599,603),'int64':(601,602)}[typ]
            matriz.append([lado,prop,ptok,t,campos[t]['nome'],typ,g,w,ctrl,vinc.get(prop,{}).get('IL_Add',''),
                           ' '.join(str(e[4]) for e in eventos if e[2]==ctrl and e[3]=='add_Validated'),
                           a,x['nome'],*[x[v] for v in builds],ilr,le,r,ilw,gr,s])
            for v,versao in zip(builds,versoes):
                inicio=int(x[v])
                largura={597:1,598:2,599:4,601:8}[r]
                por_build.append([versao,lado,prop,inicio,inicio+largura-1,largura,le,r,gr,s])
    tabela('campos','perfil propriedade token_prop token_campo campo tipo get set controle IL_Add422 Validated token_offset offset v800 v801 v802a v802b IL_offset715 IL_ler leitor IL_offset716 IL_gravar gravador',matriz)
    tabela('auditoria','build perfil propriedade inicio ultimo bytes IL715 leitor IL716 gravador',por_build)
    nomes=[(at,s.strip("'")) for at,o,a,s in c[17] if o=='ldstr']
    presets=[]
    for n in range(22,31):
        at,_,a,_=c[n][1]
        valor=int(a)
        bits=[i for i in range(64) if valor>>i&1]
        presets.append([n,m[n]['nome'].split('::')[-1],at,valor,hex(valor),' '.join(map(str,bits)),
                        ' '.join(nomes[i][1] for i in bits)])
    tabela('presets','rid metodo IL mascara hexadecimal bits chaves',presets)
    tabela('movimentos','bit byte bit_no_byte mascara IL17 chave pt en presets_RID',
           ([i,i//8,i%8,hex(1<<i),at,k,pt[k],en[k],' '.join(str(x[0]) for x in presets if x[3]>>i&1)]
            for i,(at,k) in enumerate(nomes)))
    print(len(scope),'métodos,',len(il),'instruções,',len(refs),'referências,',len(eventos),'eventos')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2,metavar=('PASTA_FMRTE','REPO_FM'))
    gerar(original=parser.parse_args().original)
