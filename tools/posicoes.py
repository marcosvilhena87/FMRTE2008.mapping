"""Fase 04.3. Confronto de leitura, propriedade, vínculo e gravação por token."""
import argparse
import csv
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from memoria import rows
from playerinfo import idiomas,builds,versoes
from atributos import numero

out=Path('player/posicoes')


def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tabela(nome,colunas,dados):
        with (dest/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    scope=sorted({n for n in m if m[n]['titular'] in ('0x02000031','0x02000017')}|
        {20,114,116,124,131,423,597,605,747,749,754,755,756,758,780,784,785,
         956,957,958,959,1085,1144,1145,1146,1177,1183,1411,1412})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/posicoes/idiomas')} for k in ('pt','en')]
    blocos={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    met={rid(x['token']):x for x in rows('inventario/metodos')}
    il=[]
    calls=[]
    for n in scope:
        for at,o,a,s in c[n]:
            if (n,at) in blocos:
                b=blocos[n,at]
            il.append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if at==b['ultima'] else ''])
            if a.startswith('0x06'):
                calls.append([n,at,o,rid(a),s])
    tabela('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tabela('chamadas','rid IL opcode destino simbolo',calls)
    tabela('metodos','rid token nome assinatura acesso instrucoes listagem',
        ([n,token(n),m[n]['nome'],met[n]['assinatura'],met[n]['acesso'],len(c[n]),m[n]['arquivo']] for n in scope))
    seq=c[371]
    def nome(i):
        return seq[i][3].split('::')[-1]
    grupos={}
    pos={}
    eventos=[]
    for i,(at,o,a,s) in enumerate(seq):
        if 'ControlCollection::Add' in s:
            grupos[nome(i-1)]=nome(i-4)
        if s.endswith('::set_Location') and nome(i-4).startswith(('txt','label')):
            pos[nome(i-4)]=numero(seq[i-2])
        if o=='ldftn':
            eventos.append([at,nome(i-2),nome(i+2),rid(a),s])
    tabela('eventos','IL371 controle evento rid metodo',eventos)
    keys=sorted({'9005','9006'}|{k for k in grupos if k.startswith(('label','btnPosition'))})
    tabela('idiomas','chave pt en',([k,pt[k],en[k]] for k in keys))
    props={x['nome']:x for x in rows('inventario/propriedades') if x['titular']=='0x02000031'}
    offsets={x['campo']:x for x in rows('memoria/offsets')}
    mapa=[]
    audit=[]
    destino={}
    for i,x in enumerate(c[394]):
        if not x[3].endswith('ControlBindingsCollection::Add'):
            continue
        ctrl=c[394][i-6][3].split('::')[-1]
        prop=c[394][i-1][3].strip("'")
        grupo=grupos[ctrl]
        label,=[k for k in pos if grupos[k]==grupo and k.startswith('label') and abs(pos[k]-pos[ctrl])<=3]
        acc=dict(y.split('=') for y in props[prop]['acessores'].split())
        g,w=rid(acc['get']),rid(acc['set'])
        campo=c[g][1][2]
        assert campo==c[w][2][2]
        j,=[j for j,r in enumerate(c[844]) if r[2]==campo and r[1]=='stfld']
        k,=[k for k,r in enumerate(c[845]) if r[2]==campo and r[1]=='ldfld']
        rt,wt=c[844][j-3][2],c[845][k-3][2]
        assert c[844][j-1][2]==token(597) and c[845][k+1][2]==token(605) and c[845][k+2][1]=='pop'
        l,r=c[844][j-1][0],c[845][k+1][0]
        a,b=offsets[rt],offsets[wt]
        destino[ctrl]=(prop,a['v800'],b['v800'])
        mapa.append([grupo,ctrl,label,pos[ctrl],pos[label],x[0],prop,props[prop]['token'],g,w,campo,
                     c[g][1][3].split('::')[-1],rt,a['v800'],l,wt,b['v800'],r,'igual' if rt==wt else 'cruzado'])
        for v,build,init in zip(builds,versoes,(756,755,754,754)):
            def valor(t):
                h,=[h for h,z in enumerate(c[init]) if z[2]==t and z[1]=='stsfld']
                assert numero(c[init][h-1])==int(offsets[t][v])
                return c[init][h][0]
            for tipo,helper in [('jogador',785),('híbrido',784)]:
                base=offsets[c[helper][1][2]][v]
                audit.append([build,tipo,prop,helper,base,init,valor(rt),valor(wt),a[v],l,b[v],r,int(b[v])-int(a[v])])
    tabela('mapa','grupo controle label y_controle y_label IL394 propriedade token_prop get set token_campo campo token_ler leitura IL844 token_gravar gravacao IL845 situacao',
           sorted(mapa,key=lambda x:int(x[13])))
    tabela('auditoria','build tipo propriedade resolver deslocamento_P inicializador IL_inicia_leitura IL_inicia_gravacao leitura IL844 gravacao IL845 delta',audit)
    botoes=[]
    for at,btn,ev,n,_ in eventos:
        if ev!='add_Click':
            continue
        for i,z in enumerate(c[n]):
            if z[3].endswith('::set_Text'):
                ctrl=c[n][i-2][3].split('::')[-1]
                assert c[n][i+2][3].endswith('::'+ctrl) and c[n][i+6][3].endswith('::WriteValue')
                botoes.append([btn,n,at,ctrl,c[n][i-1][3].strip("'"),z[0],c[n][i+6][0],*destino[ctrl]])
    tabela('botoes','botao rid IL371 controle valor set_Text WriteValue propriedade leitura gravacao',sorted(botoes,key=lambda x:x[1]))
    print(len(scope),len(il),len(mapa),len(audit),len(eventos),len(botoes))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2)
    gerar(original=parser.parse_args().original)
