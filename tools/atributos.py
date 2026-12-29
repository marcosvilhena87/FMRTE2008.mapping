"""Fase 04.2. Projeção dos atributos e dos controles originais."""
import argparse
import csv
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from memoria import rows
from playerinfo import idiomas,builds,versoes

out=Path('player/atributos')
categorias={'grpBoxPlayerFisAtt':'físico','grpBoxPlayerMentalAtt':'mental',
            'grpBoxPlayerTecAtt':'técnico','grpBoxGKAtt':'goleiro'}


def numero(x):
    assert x[1].startswith('ldc.i4')
    return int(x[2] or x[1][-1])


def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tabela(nome,colunas,dados):
        with (dest/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    scope=sorted({n for n in m if m[n]['titular']=='0x02000032'}|
        {*range(1111,1135),65,68,114,116,123,131,597,605,641,648,649,689,691,744,746,747,749,
         780,784,785,1085,1177,1183,1231,1411,1412,1413})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
    else:
        pt,en=[{x['label']:x[k] for x in rows('player/atributos/mapa')} for k in ('pt','en')]
    blocos={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    met={rid(x['token']):x for x in rows('inventario/metodos')}
    il=[]
    chamadas=[]
    for n in scope:
        for at,o,a,s in c[n]:
            if (n,at) in blocos:
                b=blocos[n,at]
            il.append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if at==b['ultima'] else ''])
            if a.startswith('0x06'):
                chamadas.append([n,at,o,rid(a),s])
    tabela('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tabela('chamadas','rid IL opcode destino simbolo',chamadas)
    tabela('metodos','rid token nome assinatura acesso instrucoes listagem',
        ([n,token(n),m[n]['nome'],met[n]['assinatura'],met[n]['acesso'],len(c[n]),m[n]['arquivo']] for n in scope))
    seq=c[1112]
    def nome(i):
        return seq[i][3].split('::')[-1]
    grupos={}
    pos={}
    eventos=[]
    for i,(at,o,a,s) in enumerate(seq):
        if 'ControlCollection::Add' in s:
            grupos[nome(i-1)]=nome(i-4)
        if s.endswith('::set_Location') and nome(i-4).startswith(('txt','label')):
            pos[nome(i-4)]=(numero(seq[i-3]),numero(seq[i-2]))
        if o=='ldftn':
            eventos.append([at,nome(i-2) or 'this',nome(i+2),rid(a),s])
    tabela('eventos','IL1112 controle evento rid metodo',eventos)
    offsets={x['campo']:x for x in rows('memoria/offsets')}
    props={x['nome']:x for x in rows('inventario/propriedades') if x['titular']=='0x02000032'}
    dados=[]
    audit=[]
    for v in rows('player/vinculos'):
        if v['rid']!='1133':
            continue
        ctrl=v['controle']
        prop=v['propriedade']
        x,y=pos[ctrl]
        grupo=grupos[ctrl]
        label,=[k for k in pos if pos[k]==(x-117,y) and grupos[k]==grupo and k.startswith('label')]
        acc=dict(p.split('=') for p in props[prop]['acessores'].split())
        g,w=rid(acc['get']),rid(acc['set'])
        campo=c[g][1][2]
        assert campo==c[w][-2][2]
        i,=[i for i,r in enumerate(c[958]) if r[2]==campo and r[1]=='stfld']
        j,=[i for i,r in enumerate(c[959]) if r[2]==campo and r[1]=='ldfld']
        t=c[958][i-3][2]
        assert t==c[959][j-3][2] and c[958][i-1][2]==token(597) and c[959][j+1][2]==token(605)
        assert c[959][j+2][1]=='pop'
        off=offsets[t]
        leitura=c[958][i-1][0]
        escrita=c[959][j+1][0]
        dados.append([categorias[grupo],prop,ctrl,label,pt.get(label,''),en.get(label,''),v['IL_Add'],
            props[prop]['token'],g,w,campo,c[g][1][3].split('::')[-1],t,off['nome'].split('::')[-1],
            *[off[k] for k in builds],leitura,escrita])
        for k,build in zip(builds,versoes):
            for tipo,helper in [('jogador',785),('híbrido',784)]:
                base=offsets[c[helper][1][2]][k]
                audit.append([build,tipo,prop,helper,base,off[k],leitura,597,escrita,605,1])
    tabela('mapa','grupo propriedade controle label pt en IL1133 token_prop get set token_campo campo token_offset offset v800 v801 v802a v802b IL958 IL959',dados)
    tabela('auditoria','build tipo propriedade resolver deslocamento_P deslocamento_base IL958 leitor IL959 gravador bytes',audit)
    presets=[]
    for n in (1123,1125,1126,1127,1128,1129,1130):
        seq=c[n]
        valores=[numero(seq[i-2]) for i,x in enumerate(seq) if x[2]==token(1121)]
        lesao=next((x[3].strip("'") for x in seq if x[1]=='ldstr'),'')
        presets.append([n,m[n]['nome'].split('::')[-1],*valores,lesao,
                        numero(seq[-4]),numero(seq[-3]),seq[-2][0]])
    tabela('presets','rid metodo m1 m5 lesao_especial CA PA IL1124',presets)
    tabela('conversoes','multiplicador interno visivel reatribuido diferenca',
           ([k,v,v//k,v//k*k,v%k] for k in (1,5) for v in range(256)))
    print(len(scope),len(il),len(dados),len(audit),len(eventos))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2)
    gerar(original=parser.parse_args().original)
