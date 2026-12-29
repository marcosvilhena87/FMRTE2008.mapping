"""Projeções estáticas da pesquisa do FMRTE 2008."""
import argparse
import ast
import csv
from pathlib import Path
from collections import defaultdict
from inicializacao import load, read, token, rid, check_image
from memoria import rows

tipos = {8,27,48,71,53,54,30,17,60,62}
pontes = {4,60,228,229,257,258,259,416,417,418,550,551,552,1084,1142,1143,
          519,1053,595,594,1231,1232,960,585,587,607,608,609,611,586,588,589,590,591,606,610,744,745,518,1052,304,305,599}
modos = 'ClubsNames PlayerFirstName PlayerSecondName PlayerCommonName Players Clubs Nations'.split()


def inteiro(x):
    op = x[1]
    if op.startswith('ldc.i4'):
        return int(x[2] or op.split('.')[-1].replace('m1','-1'))
    return ''


def ramos(seq):
    arg = next(a for _,o,a,_ in seq if o=='switch')
    return arg.strip('()').split(', ')


def gerar(out=Path('pesquisa'),original=None):
    out.mkdir(exist_ok=True)
    def tabela(nome,campos,dados):
        with (out/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(campos.split())
            w.writerows(dados)
    m,c=load()
    tipos_rid={n:int(v['titular'],16)&0xffffff for n,v in m.items()}
    base={n for n,t in tipos_rid.items() if t in tipos}
    keys=[(ast.literal_eval(s),inteiro(c[116][i+1])) for i,(at,o,a,s) in enumerate(c[116])
          if o=="ldstr" and at<next(x[0] for x in c[116] if x[1]=="switch")]
    assert sorted(k for _,k in keys)==list(range(21))
    paginas=[]
    controles=set()
    for key,k in keys:
        inicio=ramos(c[116])[k]
        seq=[x for x in c[116] if x[0]>=inicio]
        j=next(i for i,x in enumerate(seq) if x[1]=='call' and x[2].startswith('0x06'))
        helper=rid(seq[j][2])
        ctrl=next(s.split('::')[0] for _,o,a,s in c[helper] if o=='newobj')
        destino=next(n for n,v in m.items() if v['nome']==ctrl+'::load')
        controles.add(destino)
        for i,(at,o,a,s) in enumerate(c[110]):
            if o!='ldstr' or ast.literal_eval(s)!=key:
                continue
            grupo=next(g for limite,g in [(0x3d1,'s técnico'),(0x457,'s humano'),(0x589,'s híbrido'),
                (0x954,'p'),(0x9f4,'n'),(0xb17,'c clube'),(0xbbd,'c seleção'),(0xffff,'l')]
                if int(at[3:],16)<limite)
            paginas.append([grupo,at,key,ast.literal_eval(c[110][i+1][3]),k,inicio,
                ast.literal_eval(seq[1][3]),inteiro(seq[j-1]),seq[j][0],helper,ctrl,destino])
    tabela('paginas','grupo IL110 chave idioma caso IL116 currentPage modo chamada auxiliar controle load',sorted(paginas,key=lambda x:x[1]))
    scope=sorted(base|pontes|controles)
    if original:
        check_image(*original,c,scope)
        from tools.cil import CILReader
        reader=CILReader.from_file(original[0])
        t=reader.tables
        enums={}
        for x in t.rows('Constant'):
            p=t.resolve(x,'Parent')
            if p.token in reader.owners and reader.owners[p.token].rid in (28,35):
                enums[reader.owners[p.token].rid,int.from_bytes(t.resolve(x,'Value'),'little')]=t.resolve(p,'Name')
        for tipo,nomes in [(28,modos),(35,['Player','PlayerStaff','Staff'])]:
            assert [enums[tipo,i] for i in range(len(nomes))]==nomes,enums
    blocos={(rid(b['metodo']),b['inicio']):b for b in read('blocos')}
    index=[]
    partes=defaultdict(list)
    eventos=[]
    dialogos=[]
    limites=[]
    usos=defaultdict(list)
    deps=[]
    for n in scope:
        grupo='principal' if tipos_rid[n]==8 else 'entidades' if n in base else 'controles' if n in controles else 'pontes'
        index.append([n,token(n),m[n]['nome'],grupo,len(c[n]),m[n]['arquivo']])
        for i,(at,o,a,s) in enumerate(c[n]):
            if (n,at) in blocos:
                b=blocos[n,at]
            partes[grupo].append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if at==b['ultima'] else ''])
            if o in ('call','callvirt','newobj','ldftn') and a.startswith('0x06'):
                deps.append([n,at,o,rid(a),s])
            if o=='ldsfld':
                usos[a].append(f'{n}/{at}')
            if o.startswith('blt') and c[n][i-1][1]=='sub' and inteiro(c[n][i-2])==1:
                limites.append([n,m[n]['nome'],c[n][i-3][3],c[n][i-3][0],at,a])
            if o=='ldftn' and i+2<len(c[n]) and '::add_' in c[n][i+2][3]:
                eventos.append([n,at,c[n][i-2][3] or c[n][i-2][1],c[n][i+2][3],rid(a),s])
            if o=='newobj' and s=='FM_Editor.searchForm::.ctor':
                campos=[(x[0],inteiro(c[n][j-1])) for j,x in enumerate(c[n]) if x[3].endswith('::searchType')]
                il,v=campos[0] if campos else ('padrão',0)
                ret=next(x[0] for x in c[n] if x[3].endswith('::returnObj'))
                dialogos.append([n,m[n]['nome'],at,il,v,modos[v],ramos(c[485])[v],ramos(c[486])[v],ret,
                    'índice Teams' if v in (0,6) else 'ponteiro pessoa' if v==4 else 'ponteiro nome',
                    ' '.join(str(rid(x[2])) for x in c[n] if x[0]>ret and x[2].startswith('0x06'))])
    tabela('metodos','rid token nome arquivo_csv instrucoes listagem',index)
    for grupo,linhas in partes.items():
        tabela(grupo,'rid IL bloco opcode operando simbolo try sucessores_fim',linhas)
    tabela('eventos','origem IL receptor evento destino metodo',eventos)
    tabela('dialogos','rid origem construtor atribuicao modo tipo IL485 IL486 retorno unidade chamadas_posteriores',dialogos)
    tabela('limites','rid metodo tamanho leitura teste volta',limites)
    tabela('dependencias','origem IL opcode destino metodo',deps)
    tabela('perfis','token campo v800 v801 v802a v802b leituras_RID_IL',
        ([x['campo'],x['nome'],*[x[k] for k in ('v800','v801','v802a','v802b')],' '.join(usos[x['campo']])]
         for x in rows('memoria/offsets') if x['campo'] in usos))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2,metavar=('EXE','REPOSITORIO'))
    gerar(original=parser.parse_args().original)
