"""Fase 04.5. Extrai a lista, as máscaras e os acessos originais."""
import argparse
import csv
from pathlib import Path
from itertools import combinations
from inicializacao import load,read,rid,token,check_image
from memoria import rows
from playerinfo import idiomas,builds,versoes
from atributos import numero

out=Path('player/movimentos')
mask=(1<<48)-1


def hexadecimal(v):
    return f'0x{v:016X}'


def assinado(v):
    return v-(1<<64) if v>=1<<63 else v


def bits(v):
    return ' '.join(str(i) for i in range(64) if v>>i&1)


def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tabela(nome,colunas,dados):
        with (dest/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    scope=sorted({*range(8,31),4,5,7,110,116,125,131,423,601,602,674,675,714,715,716,744,746,
                  747,749,754,755,756,758,780,845,1085,1144,1145,1146,*range(1170,1174),1175,1183,1411,1413})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/movimentos/idiomas') if x[k]} for k in ('pt','en')]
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
    eventos={}
    textos={}
    for i,(at,o,a,s) in enumerate(c[9]):
        if s.endswith('::set_Text'):
            textos[c[9][i-2][3]]=c[9][i-1][3].strip("'")
        if o=='ldftn':
            ctrl=c[9][i-2][3]
            eventos[rid(a)]=[at,ctrl.split('::')[-1],textos.get(ctrl,''),s,c[9][i+2][0]]
    tabela('eventos','rid IL_ldftn controle texto_inicial metodo IL_add_Click',
           ([n,*eventos[n]] for n in sorted(eventos)))
    chaves=[]
    for i,(at,o,a,s) in enumerate(c[17]):
        if o=='ldstr':
            assert c[17][i+2][3].endswith('::Add')
            chaves.append((s.strip("'"),at,c[17][i+2][0]))
    tabela('idiomas','chave pt en',([k,pt.get(k,''),en.get(k,'')] for k in ['0017',*map(str,range(4000,4056))]))
    presets={}
    dados=[]
    for n in range(22,31):
        at,o,a,_=c[n][1]
        v=int(a)
        presets[n]=v
        dados.append([n,eventos[n][2],at,o,v,hexadecimal(v),bits(v),
                      ' '.join(chaves[i][0] for i in range(48) if v>>i&1),c[n][-2][0]])
    tabela('presets','rid botao IL_constante opcode decimal mascara bits chaves IL16',dados)
    mapa=[]
    for i in range(64):
        k,at,add=chaves[i] if i<len(chaves) else ('','','')
        v=1<<i
        mapa.append([i,i//8,i%8,hexadecimal(v),assinado(v),v.to_bytes(8,'little').hex(' '),k,
                     pt.get(k,'') if k else '',en.get(k,'') if k else '',at,add,
                     ' '.join(str(n) for n,num in presets.items() if num&v),
                     'visível' if k else 'sem item',hexadecimal(v&mask)])
    tabela('bits','bit byte bit_no_byte mascara int64 bytes_LE chave pt en IL17 IL_Add presets situacao projecao_15',mapa)
    tabela('combinacoes','rid_a rid_b mascara_uniao bits_comuns total_uniao',
           ([a,b,hexadecimal(x|y),bits(x&y),bin(x|y).count('1')] for (a,x),(b,y) in combinations(presets.items(),2)))
    seletores={(int(x['rid']),int(x['perfil'])):int(x['chamadas_internas'])
               for x in rows('memoria/seletores') if x['rid'] in ('758','1175')}
    offsets={x['campo']:x for x in rows('memoria/offsets')}
    audit=[]
    for idx,(v,build) in enumerate(zip(builds,versoes)):
        for tipo,sel,t in [('jogador',758,'0x04000307'),('jogador-técnico',1175,'0x0400051C')]:
            init=seletores[sel,idx]
            i,=[i for i,y in enumerate(c[init]) if y[2]==t and y[1]=='stsfld']
            d=numero(c[init][i-1])
            assert str(d)==offsets[t][v]
            j,=[i for i,x in enumerate(c[715]) if x[2]==t]
            k,=[i for i,x in enumerate(c[716]) if x[2]==t]
            assert c[715][j+2][2]==token(601) and c[716][k+4][2]==token(602)
            assert c[715][j+3][2]==c[716][k+3][2]=='0x040002D3' and c[716][k+5][1]=='pop'
            for bit in range(64):
                audit.append([build,tipo,bit,init,c[init][i][0],t,d,d+bit//8,bit%8,
                              c[715][j+2][0],c[716][k+4][0],int(bit<48)])
    tabela('auditoria','build tipo bit init IL_init token_offset inicio_Int64 byte_relativo_P bit_no_byte IL715 IL716 item_na_tela',audit)
    print(len(scope),len(il),len(calls),len(audit),len(eventos))
    return presets


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2)
    gerar(original=parser.parse_args().original)
