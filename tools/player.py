"""Projeções estáticas de Player. Executar a partir da raiz."""
import argparse
import csv
from collections import defaultdict
from pathlib import Path
from inicializacao import load, read, rid, token, check_image
from memoria import rows

tipo='0x0200002F'
perfis=('v800','v801','v802a','v802b')
componentes=('PlayerInfo','PlayerAttributes','Positions','Personality','Contract','LoanContract','Relations','Relation')
resolucao={367,368,758,759,761,762,763,771,772,773,780,781,784,785,786,787,1077,1078,
           1175,1177,1178,1181,1183,594,*range(597,606)}
telas={4,5,116,131,279,281,394,395,557,1084,1133,1134,1152,1155,*range(1123,1131)}


def gerar(out=Path('player'),original=None):
    out.mkdir(exist_ok=True)
    def gravar(nome,colunas,dados):
        with (out/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    campos={x['token']:x for x in rows('inventario/campos') if x['titular']==tipo}
    met={rid(x['token']):x for x in rows('inventario/metodos')}
    nucleo={n for n in m if m[n]['titular']==tipo}
    alvos=set(campos)|{token(n) for n in nucleo}
    consumidores={n for n in m if any(a in alvos for _,_,a,_ in c[n])}-nucleo
    comp={n for n in m if m[n]['nome'].split('::')[0].split('.')[-1] in componentes}
    escopo=sorted(nucleo|consumidores|comp|resolucao|telas)
    if original:
        check_image(*original,c,escopo)
    blocos={(rid(b['metodo']),b['inicio']):b for b in read('blocos')}
    refs=defaultdict(list)
    for n in m:
        for at,o,a,s in c[n]:
            if a in alvos:
                refs[a].append((n,at,o))
    def pontos(t):
        return ' '.join(f'{n}/{at}' for n,at,o in refs[t])
    gravar('campos','token nome tipo acesso modificadores operacoes_RID_IL',
        ([t,x['nome'],x['tipo_ou_base'],x['acesso'],x['modificadores'],
          ' '.join(f'{n}/{at}/{o}' for n,at,o in refs[t])] for t,x in campos.items()))
    props=[]
    for x in rows('inventario/propriedades'):
        if x['titular']!=tipo:
            continue
        linha=[x['token'],x['nome'],x['tipo_ou_base'],x['acesso']]
        acessores=dict(a.split('=') for a in x['acessores'].split())
        for chave in ('get','set'):
            t=acessores.get(chave)
            if t:
                linha.extend([rid(t),' '.join(at+'/'+o+'/'+s.split('::')[-1] for at,o,a,s in c[rid(t)] if a in campos),pontos(t)])
            else:
                linha.extend(['']*3)
        props.append(linha)
    gravar('propriedades','token nome tipo acesso get leitura usos_get set operacoes usos_set',props)
    grupos=defaultdict(list)
    chamadas=[]
    memoria=[]
    usos=defaultdict(list)
    metodos=[]
    offsets={x['campo']:x for x in rows('memoria/offsets')}
    for n in escopo:
        grupo='player' if n in nucleo else 'componentes' if n in comp else 'resolucao' if n in resolucao else 'interface'
        v=m[n]
        metodos.append([n,token(n),v['nome'],met[n]['assinatura'],met[n]['acesso'],met[n]['modificadores'],
                        grupo,len(c[n]),v['arquivo'],pontos(token(n))])
        for i,(at,o,a,s) in enumerate(c[n]):
            if (n,at) in blocos:
                b=blocos[n,at]
            grupos[grupo].append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if at==b['ultima'] else ''])
            if o=='ldsfld' and a in offsets:
                usos[a].append(f'{n}/{at}')
            if a.startswith('0x06') and o in ('call','callvirt','newobj','ldftn'):
                k=rid(a)
                virtual={(747,'IL_0171'):363,(749,'IL_00BC'):364}.get((n,at),'')
                chamadas.append([n,at,o,k,s,virtual])
                if k==594 or 597<=k<=605:
                    contexto=c[n][max(0,i-8):i]
                    memoria.append([n,at,'gravar' if k>=602 else 'ler',k,s.split('::')[-1],
                        ' '.join(x[0]+'/'+x[3].split('::')[-1] for x in contexto if x[2] in offsets),
                        c[n][i+1][1]])
    for nome,linhas in grupos.items():
        gravar(nome,'rid IL bloco opcode operando simbolo try sucessores_fim',linhas)
    gravar('metodos','rid token nome assinatura acesso modificadores grupo instrucoes listagem referencias_Player',metodos)
    gravar('dependencias','rid IL opcode destino simbolo override_Loan_confirmado',chamadas)
    gravar('memoria','rid IL sentido destino operacao offsets_nas_8_anteriores proximo_opcode',memoria)
    gravar('perfis','token nome v800 v801 v802a v802b leituras_RID_IL',
           ([t,x['nome'],*[x[p] for p in perfis],' '.join(usos[t])] for t,x in offsets.items() if usos[t]))
    gravar('consumidores','rid origem IL opcode token membro',
        sorted([n,m[n]['nome'],at,o,t,campos[t]['nome'] if t in campos else m[rid(t)]['nome']]
               for t in refs for n,at,o in refs[t] if n not in nucleo))
    pares=[]
    for ler,salvar in [(715,716),(672,673),(844,845),(958,959),(356,357),(363,364)]:
        registros=defaultdict(lambda:[[],[]])
        for lado,n in enumerate((ler,salvar)):
            for i,(at,o,t,s) in enumerate(c[n]):
                if o!='ldsfld' or t not in offsets:
                    continue
                trecho=[]
                for x in c[n][i+1:]:
                    if x[1]=='ldsfld':
                        break
                    trecho.append(x)
                for j,x in enumerate(trecho):
                    if x[2].startswith('0x06') and 597<=rid(x[2])<=605:
                        alvo=trecho[j+1] if lado==0 else trecho[j-1]
                        registros[t][lado].append(f'{at}/{x[0]}/{rid(x[2])}/'+(alvo[3].split('::')[-1] or alvo[1]))
        for t,(l,g) in registros.items():
            pares.append([ler,salvar,t,offsets[t]['nome'],' '.join(l),' '.join(g)])
    gravar('pares','carga gravacao token campo leituras escritas',pares)
    bindings=[]
    props_por_tipo={(m[rid(x['acessores'].split()[0].split('=')[1])]['nome'].split('::')[0].split('.')[-1],x['nome']):x
                    for x in rows('inventario/propriedades') if x['acessores']}
    for n in (394,422,1133):
        for i,(at,o,a,s) in enumerate(c[n]):
            if not s.endswith('::get_DataBindings') or c[n][i+1][1]!='ldstr':
                continue
            fim=next(j for j in range(i+1,len(c[n])) if c[n][j][3].endswith('::Add'))
            campos_ui=[x[3].split('::')[-1] for x in c[n][i:fim] if x[1]=='ldfld']
            prop=next(x[3].strip("'") for x in c[n][i+2:fim] if x[1]=='ldstr')
            classe={'Information':'PlayerInfo','Attributes':'PlayerAttributes'}.get(campos_ui[-1],campos_ui[-1])
            ref=props_por_tipo.get((classe,prop),{})
            bindings.append([n,at,c[n][i-1][3].split('::')[-1],c[n][i+1][3],'.'.join(campos_ui),
                             classe,prop,c[n][fim][0],ref.get('token',''),ref.get('acessores','')])
    gravar('vinculos','rid IL controle atributo origem classe propriedade IL_Add token acessores',bindings)
    clonar=[]
    destinos=next(x[2] for x in c[1085] if x[1]=='switch').strip('()').split(', ')
    for i,ini in enumerate(destinos):
        fim=(destinos+['IL_02E0'])[i+1]
        clonar.append([i,ini,fim,' '.join(x[0]+'/'+x[3].split('::')[-1] for x in c[1085]
                   if ini<=x[0]<fim and (x[1]=='stfld' or '::set_' in x[3]))])
    gravar('clonagem','indice inicio limite_exclusivo atribuicoes_RID1085',clonar)
    eventos=[]
    for n in m:
        for i,(at,o,a,s) in enumerate(c[n]):
            if o=='ldftn' and a.startswith('0x06') and rid(a) in escopo:
                prox=c[n][i+1:i+4]
                eventos.append([n,at,c[n][i-2][3],next((x[3] for x in prox if '::add_' in x[3]),''),rid(a),s,m[n]['arquivo']])
    gravar('eventos','origem IL referencia evento destino metodo listagem',eventos)
    return escopo


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2)
    gerar(original=parser.parse_args().original)
