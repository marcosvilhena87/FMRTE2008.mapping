"""Fase 04.13. Cruzamento de evidências do editor original."""
from inicializacao import load,read,check_image,token,rid,Path,csv,argparse
from memoria import rows
from collections import Counter,defaultdict
out=Path('player/consolidacao')
phases=['','info','atributos','posicoes','personalidade','movimentos','contrato','emprestimo','relacoes','lesoes','identidade','hibridos','coletivas']
profiles=('44497','48774','52395','52512')
types='Persons Coach CoachAttributes staffAttributes staffInformation Player PlayerInfo PlayerAttributes Positions Personality Contract LoanContract Relations Relation Players Contracts PlayersList playersPrefMoves contractsInformation playersPositions personInformation relation cloneCenter playersAttributes clubsPlayers relations'.split()
def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,sorted(m))
    names={x['TypeDef']:x['nome'] for x in rows('inventario/tipos')}
    core={n for n,x in m.items() if names[x['titular']] in types}
    fields={x['token'] for x in rows('inventario/campos') if names[x['titular']] in types}
    targets=fields|{token(n) for n in core}|{t for t,x in names.items() if x in types}
    refs=[(n,i,a,s) for n in m if n not in core for i,o,a,s in c[n] if a in targets]
    required=core|{n for n,*_ in refs}
    usage=defaultdict(list)
    report=[]
    for j,p in enumerate(phases):
        directory=Path('player')/p
        files=sorted(directory.glob('cil*.csv')) if j else [directory/(k+'.csv') for k in ('player','componentes','resolucao','interface')]
        if j==4:files=[directory/(k+'.csv') for k in ('nucleo','telas')]
        by=defaultdict(list)
        for f in files:
            for x in rows(str(f.with_suffix(''))):
                by[int(x['rid'])].append(tuple(x[k] for k in ('IL','opcode','operando','simbolo')))
        for n,l in by.items():assert l==c[n],(p,n,len(l),len(c[n]))
        manifest={int(x['rid']) for x in rows(str(directory/'metodos'))}
        assert manifest==set(by),(p,manifest^set(by))
        new=set(by)-usage.keys()
        report.append([j,p or 'Player',len(by),sum(map(len,by.values())),len(new),sum(len(c[n]) for n in new)])
        for n in by:usage[n].append(str(j))
    tab('etapas','etapa tema metodos instrucoes novos_RIDs novas_IL',report)
    missing=required-usage.keys()
    print('antes',len(usage),sum(len(c[n]) for n in usage),'núcleo',len(core),'necessários',len(required),'ausentes',len(missing))
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    complement=[]
    for n in sorted(missing|({84,297,515,1005,1098}-usage.keys())):
        usage[n].append('13')
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            complement.append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
    tab('complemento','rid IL bloco opcode operando simbolo try sucessores_fim',complement)
    tab('referencias','rid IL token membro',refs)
    tab('cobertura','RID token tipo metodo universo IL etapas listagem',(
        [n,token(n),names[x['titular']],x['nome'],'núcleo' if n in core else 'referência' if n in required else 'contexto' if n in usage else 'fora',len(c[n]),' '.join(usage.get(n,[])),x['arquivo']] for n,x in m.items()))
    for group in [core,required-core,required,set(usage),set(m)]:
        print(len(group),sum(len(c[n]) for n in group))
    print('complemento',len(complement),'referências',len(refs))
    assert all(n in usage for n in required)
    ctrl={x['controle']:x for x in rows('player/hibridos/controles')}
    validators=[]
    for j,(i,o,a,s) in enumerate(c[184]):
        if a not in (token(189),token(210)):continue
        key=c[184][j-2][3].split('::')[-1]
        if not key:
            assert i=='IL_49B6'
            continue
        x=ctrl.pop(key)
        validators.append([key,i,rid(a),x['IL205'],x['campo'],x['delta_T'],x['IL1315'],x['IL1316']])
    assert not ctrl
    tab('validacao_tecnica','controle IL184 validador IL205 campo delta_T IL1315 IL1316',validators)
    lookup={(n,i):a for n in usage for i,o,a,s in c[n]}
    matrix=[]
    def pair(kind,g,f,size,r,il,addr,w='',iw='',aw=''):
        def aux(n,i):
            if not n:return ''
            a=rid(lookup[int(n),i])
            assert {597:1,598:2,599:4,601:8,602:8,603:4,604:2,605:1}[a]==int(size)
            return a
        ra,wa=aux(r,il),aux(w,iw)
        assert ra in (597,598,599,601) and wa in ('',602,603,604,605)
        matrix.append([v,kind,g,f,size,r,il,ra,addr,w,iw,wa,aw,'só leitura' if not w else 'simétrico' if addr==aw else 'divergente'])
    def data(file):return [x for x in rows('player/'+file) if x['build']==v]
    groups={'Informação':'PlayerInfo','Identidade':'Player','Clínico':'lesoes','Atributos':'atributos','Posições':'posicoes','Personalidade':'Personalidade Player','Contrato':'Contrato Player','Empréstimo':'LoanContract'}
    for v in profiles:
        for x in data('coletivas/gravacoes'):
            g=groups[x['grupo']]
            pair('comum',g,x['endereco'] if g=='lesoes' else x['campo'],x['bytes'],x['RID_R'],x['IL_R'],x['endereco_R'],x['RID'],x['IL'],x['endereco'])
        pair('comum','Player','ID',4,747,'IL_007C','P+256')
        for x in data('contrato/auditoria'):
            if x['rota']=='jogador' and x['sentido']=='R' and x['campo'] in ('cPointer','pPointer'):
                pair('comum','Contrato Player',x['campo'],4,356,x['IL_chamada'],'C+'+x['delta_C'])
        for x in data('emprestimo/auditoria'):
            if x['rid']=='363' and x['papel'] in ('cPointer','pPointer'):
                pair('comum','LoanContract',x['papel'],4,363,x['IL'],x['endereço'])
        rel=[x for x in data('relacoes/auditoria') if x['rota']=='jogador']
        for x in rel:
            if x['sentido']!='R':continue
            w=next((y for y in rel if y['sentido']=='W' and x['campo']==y['campo']),{})
            pair('comum','relacoes',x['campo'] or x['endereço'],x['bytes'],x['rid'],x['IL'],x['endereço'],w.get('rid',''),w.get('IL',''),w.get('endereço',''))
        for x in data('hibridos/pares'):
            def addr(k):return x['base']+format(int(x[k]),'+d') if x[k] else ''
            pair('híbrido',x['grupo'],x['campo'],x['bytes'],x['rid_R'],x['IL_R'],addr('leitura'),x['rid_W'],x['IL_W'],addr('escrita'))
    tab('campos','build perfil grupo campo bytes RID_R IL_R aux_R origem RID_W IL_W aux_W destino resultado',matrix)
    print(Counter((x[1],x[-1]) for x in matrix))
    paired=[]
    for v in profiles:
        common,hybrid=({(x[2],x[3]):x for x in matrix if x[0]==v and x[1]==k and x[9]} for k in ('comum','híbrido'))
        for key,x in common.items():
            y=hybrid.get(key)
            if not y:
                assert key[0]=='LoanContract',key
                continue
            assert int(x[4])==int(y[4]) and x[8][0]==y[8][0] and x[12][0]==y[12][0]
            paired.append([v,*key,x[8],y[8],int(x[8][1:])-int(y[8][1:]),x[12],y[12],int(x[12][1:])-int(y[12][1:])])
    tab('comparacao','build grupo campo comum_R hibrido_R delta_R comum_W hibrido_W delta_W',paired)
    print(Counter((x[5],x[8]) for x in paired))
    # A ordem dos RIDs agrupa evidências, sem pressupor arestas diretas.
    flows=[]
    for v in profiles:
        ident=data('identidade/perfis')[0]
        hybrid=data('hibridos/perfis')[0]
        screen=c[1098]
        import re
        literal=re.findall('IL_....',next(a for i,o,a,s in screen if o=='switch'))[profiles.index(v)]
        addr=next(s.strip("'") for i,o,a,s in screen if i==literal)
        for kind in ('comum','híbrido'):
            h=kind=='híbrido'
            marker=ident['híbrido' if h else 'jogador']
            assert not h or marker==hybrid['marcador_hibrido']
            base='P=PERSON' if h else 'P=ACTUAL_PLAYER'
            def flow(label,phase,methods,result,issue='',state='mapeado'):
                assert set(methods)<=usage.keys(),(label,set(methods)-usage.keys())
                flows.append([v,kind,label,phase,marker,base,' '.join(map(str,methods)),result,state,issue])
            flow('Índice',11,[609,1174,1175,1176,1177,1183,1193] if h else [757,758,780,787,789],'Persons e subtipo 1' if h else 'Players e ponteiro direto','P01' if h else '')
            flow('Busca por ID',10,[1182,1184] if h else [759,774],'Índice da coleção correspondente','P01')
            flow('Busca por nome',10,[1185,1186,1190,1191,594] if h else [764,765,766,767,775,595],'StartsWith em nomes carregados' if h else 'Comparação de prefixo por Regex','P01 P02')
            flow('Pessoa da tela atual',10,[84,169,1098,1003,1005,773,110],'0x'+addr+' / tentativa via Players','P01','sem ramo Persons' if h else 'condicional')
            flow('Carga completa',11,[746,747,1177] if h else [744,747],'tipo 1' if h else 'tipo 0')
            flow('Carga parcial',0,[745,747],'745 força infoOnly e usa tipo 0','P03','sem variante híbrida' if h else 'parcial')
            flow('Identidade e nomes',10,[416,417,418,422,423,747,749,771,594],'Referências compartilhadas de nomes','P02 P04' if h else 'P02')
            flow('País',10,[399,422,423,731,732,749],'Ponteiro de seleção','P04' if h else '')
            flow('Informações pessoais',1,[422,423,715,716,749],'20 campos em PlayerInfo','P05')
            flow('Nascimento e idade',1,[1097,1099,110,1141,715,716],'Ano e dia relativo, idade calculada','P25')
            flow('CA, PA e reputações',1,[715,716,1124],'Cinco valores de jogador','P06')
            flow('Atributos',2,[784 if h else 785,957,958,959,1133,1134],'54 bytes em A = D(P%+d)'%int(hybrid['delta_A_hibrido' if h else 'delta_A_comum']),'P07')
            flow('Predefinições e variações',2,list(range(1121,1133)), 'Sete perfis e ajuste de valores','P06 P07')
            flow('Posições',3,[394,395,843,844,845],'25 bytes na mesma A','P08')
            flow('Personalidade',4,[1178 if h else 786,672,673,749],'8 bytes em S = D(P+%d)'%(204 if h else 440),'P09')
            flow('Movimentos',5,[11,12,15,16,19,20,21,*range(22,31),715,716,749],'64 bits, 48 opções e 9 predefinições','P10 P08 P26')
            flow('Contrato',6,[1181 if h else 367,279,281,356,357,749],'C = D(D(P+%d)) se raiz válida'%(160 if h else 396),'P11 P12 P24' if h else 'P11 P12')
            flow('Empréstimo',7,[747,279] if h else [368,363,364,279,281,749],'Loan nulo' if h else 'L via raiz +4 e marcador 22335388','P13','ausente' if h else 'condicional')
            flow('Relações',8,[747,1154,1155,1152,557,1331,1332],'H = D(P+%d), registros de 8 bytes'%(208 if h else 444),'P14 P15')
            flow('Lesão',9,[717,718,425,747,749],'B = D(P+48), B+20','P16 P17 P27' if h else 'P16 P27')
            flow('Suspensão',9,[719,720,424,747,749],'B = D(P+48), B+32','P16 P17 P27' if h else 'P16 P27')
            flow('Salvar dados',0,[131,423,749,1413],'Salvamento amplo sem confirmação individual','P18 P08'+(' P04' if h else ''))
            for title,n in [('Listar',1143),('Curar',1144),('Remover suspensões',1145),('Inspirar',1146)]:
                flow(title,12,[1078,787,744,1141,n],'Grade' if n==1143 else 'Vetor até N−1 exclusivo','P01' if n==1143 else 'P19'+(' P05' if n==1146 else ''),'sem tratamento híbrido' if h else 'condicional')
            flow('Clonagem',12,[1083,1084,1085,1086,773,744,749],'15 exclusões, caminho comum','P20 P21 P22 P08 P18','sem rota dedicada' if h else 'condicional')
            if h:
                flow('Atributos técnicos',11,[184,189,210,205,206,1232,1233,1315,1316],'40 bytes em T = D(P−16)','P23')
                flow('CA e PA técnicas',11,[195,196,197,198,199,200,201,202,1232,1233],'CA, PA e reputações de técnico não persistem por 1233','P23','leitura sem escrita')
                flow('Dados compartilhados de Coach',11,[1232,1233,1178,1181,673,357],'Reenvio de dados comuns pelo salvamento técnico','P09 P18')
    tab('funcional','build perfil funcao etapa marcador base RIDs efeito situacao achados',flows)
    print(len(flows))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    gerar(original=p.parse_args().original)
