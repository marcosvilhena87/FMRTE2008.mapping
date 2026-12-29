"""Fase 04.4. Rastreia os campos de Personality pelo token de cada membro."""
import argparse
import csv
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from memoria import rows
from playerinfo import idiomas,builds,versoes
from atributos import numero

out=Path('player/personalidade')
rotas=[('jogador','Player',786,747,749),('técnico','Coach',1178,1232,1233),
       ('jogador-técnico','Player',1178,747,749),('jogador-técnico','Coach',1178,1232,1233),
       ('humano','Coach',1178,1232,1233)]


def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tabela(nome,colunas,dados):
        with (dest/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    scope=sorted({n for n in m if m[n]['titular']=='0x0200002D'}|
        {20,110,114,116,117,129,131,205,206,238,242,247,248,252,253,261,262,263,264,397,401,406,407,
         411,412,420,421,422,423,597,599,605,743,744,745,746,747,749,754,755,756,758,773,780,782,
         786,*range(1080,1086),1144,1145,1146,*range(1170,1174),1175,1177,1178,1183,
         1231,1232,1233,1411,1412})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/personalidade/idiomas')} for k in ('pt','en')]
    blocos={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    met={rid(x['token']):x for x in rows('inventario/metodos')}
    il={'nucleo':[],'telas':[]}
    calls=[]
    grupo={n:'telas' if n in (238,397) else 'nucleo' for n in scope}
    for n in scope:
        for at,o,a,s in c[n]:
            if (n,at) in blocos:
                b=blocos[n,at]
            il[grupo[n]].append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if at==b['ultima'] else ''])
            if a.startswith('0x06'):
                calls.append([n,at,o,rid(a),s])
    for nome,dados in il.items():
        tabela(nome,'rid IL bloco opcode operando simbolo try sucessores_fim',dados)
    tabela('chamadas','rid IL opcode destino simbolo',calls)
    tabela('metodos','rid token nome assinatura acesso instrucoes arquivo listagem',
        ([n,token(n),m[n]['nome'],met[n]['assinatura'],met[n]['acesso'],len(c[n]),grupo[n],m[n]['arquivo']] for n in scope))
    offsets={x['campo']:x for x in rows('memoria/offsets')}
    props={x['nome']:x for x in rows('inventario/propriedades') if x['titular']=='0x0200002D'}
    seletores={(int(x['rid']),int(x['perfil'])):int(x['chamadas_internas'])
               for x in rows('memoria/seletores') if x['rid'] in ('758','1175')}
    def inicializacao(init,t,v):
        j,=[i for i,x in enumerate(c[init]) if x[1]=='stsfld' and x[2]==t]
        assert numero(c[init][j-1])==int(offsets[t][v])
        return c[init][j][0]
    mapa=[]
    audit=[]
    for prop,x in props.items():
        if prop=='Pointer':
            continue
        acc=dict(y.split('=') for y in x['acessores'].split())
        g,w=rid(acc['get']),rid(acc['set'])
        campo=c[g][1][2]
        assert campo==c[w][2][2]
        j,=[i for i,r in enumerate(c[672]) if r[2]==campo and r[1]=='stfld']
        k,=[i for i,r in enumerate(c[673]) if r[2]==campo and r[1]=='ldfld']
        t=c[672][j-3][2]
        assert t==c[673][k-3][2] and c[672][j-1][2]==token(597) and c[673][k+1][2]==token(605)
        assert c[673][k+2][1]=='pop'
        l,r=c[672][j-1][0],c[673][k+1][0]
        mapa.append([prop,x['token'],x['tipo_ou_base'],g,w,campo,c[g][1][3].split('::')[-1],
                     t,offsets[t]['nome'],*[offsets[t][v] for v in builds],l,c[672][j][0],c[673][k][0],r])
        for idx,(v,build) in enumerate(zip(builds,versoes)):
            for tipo,classe,helper,carregar,salvar in rotas:
                base=c[helper][1][2]
                init=seletores[758 if helper==786 else 1175,idx]
                initcampo=seletores[758,idx]
                chamada,=[y[0] for y in c[carregar] if y[2]==token(helper)]
                grava,=[y[0] for y in c[salvar] if y[2]==token(673)]
                audit.append([build,tipo,classe,prop,carregar,chamada,helper,offsets[base][v],init,
                              inicializacao(init,base,v),initcampo,inicializacao(initcampo,t,v),
                              offsets[t][v],l,salvar,grava,r])
    tabela('mapa','propriedade token_prop tipo get set token_campo campo token_offset offset v800 v801 v802a v802b IL597 IL_stfld672 IL_ldfld673 IL605',mapa)
    tabela('auditoria','build pessoa classe propriedade carga IL_resolver resolver deslocamento_P init_base IL_base init_atributo IL_offset deslocamento_B IL672 salvar IL_savePersonality IL673',audit)
    vinculos=[]
    idiomas_usados={'3018','5009','5016','1002'}
    for init,loadrid in [(238,263),(397,422)]:
        seq=c[init]
        def nome(i):
            return seq[i][3].split('::')[-1]
        grupo={nome(i-1) for i,x in enumerate(seq) if 'ControlCollection::Add' in x[3] and nome(i-4)=='grpPlayerPersonality'}
        pos={nome(i-4):numero(seq[i-2]) for i,x in enumerate(seq) if x[3].endswith('::set_Location') and nome(i-4) in grupo}
        for i,x in enumerate(c[loadrid]):
            if not x[3].endswith('::Personality'):
                continue
            ctrl=c[loadrid][i-5][3].split('::')[-1]
            prop=c[loadrid][i+1][3].strip("'")
            label,=[k for k in pos if k!=ctrl and pos[k]==pos[ctrl]]
            idiomas_usados.add(label)
            assert ctrl=='txtPer'+prop and c[loadrid][i+4][2]=='0x0A0001C5'
            ev={nome(j+2):f'{rid(z[2])}/{z[0]}' for j,z in enumerate(seq) if z[1]=='ldftn' and nome(j-2)==ctrl}
            vinculos.append([init,ctrl,label,pt[label],en[label],loadrid,x[0],prop,c[loadrid][i+4][0],
                             ev['add_Enter'],ev['add_Leave'],ev['add_Validated']])
    tabela('vinculos','init controle label pt en load IL_Personality propriedade IL_Add Enter Leave Validated',vinculos)
    tabela('idiomas','chave pt en',([k,pt[k],en[k]] for k in sorted(idiomas_usados)))
    tabela('rotas','origem metodo IL destino',([n,m[n]['nome'],at,rid(a)] for n in sorted(m)
        for at,o,a,s in c[n] if a in {token(v) for v in (653,654,655,672,673,749,1233,786,1178,782)}))
    print(len(scope),{k:len(v) for k,v in il.items()},len(audit),len(vinculos))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2)
    gerar(original=parser.parse_args().original)
