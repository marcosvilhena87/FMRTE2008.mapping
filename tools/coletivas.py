"""04.12. Cruza as rotas coletivas com as operações de Player comum."""
from identidade import Path,rows,numero,check_image,load,read,rid,token,versoes,idiomas
import csv,argparse,re

out=Path('player/coletivas')
def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    scope=sorted({4,110,116,120,121,489,490,519,1053,*range(991,995),*range(1077,1089),
        *range(1135,1147),*range(343,346),*range(356,369),*range(597,606),*range(653,656),
        *range(672,788),790,791,843,844,845,957,958,959})
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,scope)
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[[],[]]
    routes=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il[int(n>=1000)].append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
            if a.startswith('0x06'):routes.append([n,i,o,rid(a),s])
    for j,l in enumerate(il):tab('cil'+str(j),'rid IL bloco opcode operando simbolo try sucessores_fim',l)
    tab('metodos','rid token nome instrucoes arquivo',([n,token(n),m[n]['nome'],len(c[n]),'cil'+str(int(n>=1000))+'.csv'] for n in scope))
    tab('chamadas','rid IL opcode destino simbolo',routes)
    labels=[(i,s.strip("'")) for i,o,a,s in c[1081] if o=='ldstr']
    if original:
        pt,en=idiomas(original[0])
        tab('idiomas','chave PT EN',([k,pt[k],en[k]] for k in [*map(str,range(5000,5026)),'btnHealAll','btnUnbanAll','btnInspireTeam','btnListAll']))
    cases=re.findall('IL_....',next(a for i,o,a,s in c[1085] if o=='switch'))
    assert len(cases)==len(labels)==15
    exclusions=[]
    for j,(i,key) in enumerate(labels):
        end=(cases+['IL_02E0'])[j+1]
        writes=[l+'/'+s.split('::')[-1] for l,o,a,s in c[1085] if cases[j]<=l<end and (o=='stfld' or '::set_' in s)]
        exclusions.append([j,key,i,cases[j],end,' '.join(writes)])
    tab('exclusoes','indice chave IL1081 inicio1085 limite_exclusivo atribuicoes',exclusions)
    events=[]
    for n in (1088,1136):
        for j,(i,o,a,s) in enumerate(c[n]):
            if o=='ldftn':
                events.append([n,i,rid(a),s,*next((l,t.split('::')[-1]) for l,op,b,t in c[n][j:] if '::add_' in t)])
    tab('eventos','rid IL handler metodo IL_vinculo evento',events)
    setters=[]
    for n in (1144,1145,1146):
        for j,(i,o,a,s) in enumerate(c[n]):
            if '::set_' in s:
                val=next(x for x in reversed(c[n][:j]) if x[1].startswith('ldc.i4'))
                setters.append([n,i,rid(a),s.split('::set_')[1],val[0],numero(val)])
    tab('comandos','rid IL setter campo IL_constante valor',setters)
    audit=[]
    profiles=[]
    for v in versoes:
        def data(g):return [x for x in rows('player/'+g+'/auditoria') if int(x['build'])==v]
        init=int(data('emprestimo')[0]['init_teams'])
        offsets=[numero(c[init][j-1]) for j,(i,o,a,s) in enumerate(c[init]) if a in ('0x040003F6','0x040003F7','0x040003F8')]
        profiles.append([v,init,*offsets,data('atributos')[0]['deslocamento_P']])
        def add(g,f,addr,size,n,i,ex='',guard=''):
            j=next(j for j,x in enumerate(c[n]) if x[0]==i)
            aux=rid(c[n][j][2])
            assert aux in (602,603,604,605) and c[n][j+1][1]=='pop'
            target='origem' if g in ('Contrato','Empréstimo') else 'destino'
            changes=[next((str(t[5]) for t in setters if t[0]==k and t[3].lower()==f.lower()),'reenvio') for k in (1144,1145,1146)]
            audit.append([v,g,f,addr,size,n,i,aux,guard,*changes,ex,target])
        for x in data('lesoes'):
            if x['rota']=='jogador' and x['sentido']=='W':
                add('Clínico','IsBaned' if x['endereco']=='B+32' else 'IsInjured',x['endereco'],1,749,x['IL'],'',x['marcador_exigido'])
        for x in data('identidade'):
            if x['rota']=='Player' and x['sentido']=='W':
                add('Identidade',x['campo'],'P+'+x['delta_P'],4,749,x['IL'],dict(primeiro=0,sobrenome=0,comum=1,país=2)[x['campo']])
        for x in data('info'):
            if x['perfil']=='jogador':
                f=x['propriedade']
                ex=dict(DiaMesNasc=3,AnoNasc=3,Value=7,AskValue=8,IntCaps=9,IntGoals=10,SubCaps=11,SubGoals=12,Altura=13,Peso=14)
                add('Informação',f,'P+'+x['inicio'],x['bytes'],716,x['IL716'],ex.get(f,''),'Information')
        for x in data('personalidade'):
            if x['pessoa']=='jogador' and x['classe']=='Player':
                add('Personalidade',x['propriedade'],'S+'+x['deslocamento_B'],1,673,x['IL673'],4,'Personality')
        for x in data('atributos'):
            if x['tipo']=='jogador':add('Atributos',x['propriedade'],'A+'+x['deslocamento_base'],1,959,x['IL959'],5,'Attributes')
        for x in data('posicoes'):
            if x['tipo']=='jogador':add('Posições',x['propriedade'],'A+'+x['gravacao'],1,845,x['IL845'],6,'Positions')
        for x in data('contrato'):
            if x['rota']=='jogador' and x['sentido']=='W':add('Contrato',x['campo'],'C+'+x['delta_C'],x['bytes'],357,x['IL_chamada'],'','Contract')
        for x in data('emprestimo'):
            if x['sentido']=='W':add('Empréstimo',x['papel'],x['endereço'],x['bytes'],364,x['IL'],'','Loan')
        # Pareamento por identidade lógica, inclusive MAC/MAD.
        reads={}
        def register(group,name,addr,n,i):
            inst=next(x for x in c[n] if x[0]==i)
            aux=rid(inst[2])
            assert aux in (597,598,599,601)
            assert (group,name) not in reads
            reads[group,name]=[addr,n,i,aux]
        for x in data('lesoes'):
            if x['rota']=='jogador' and x['rid']=='747' and x['marcador_exigido']:
                register('Clínico','IsBaned' if x['endereco']=='B+32' else 'IsInjured',x['endereco'],747,x['IL'])
        for x in data('identidade'):
            if x['rota']=='Player' and x['sentido']=='R' and x['campo'] in ('primeiro','sobrenome','comum','país'):
                register('Identidade',x['campo'],'P+'+x['delta_P'],int(x['rid']),x['IL'])
        for x in data('info'):
            if x['perfil']=='jogador':register('Informação',x['propriedade'],'P+'+x['inicio'],715,x['IL715'])
        for x in data('personalidade'):
            if x['pessoa']=='jogador' and x['classe']=='Player':register('Personalidade',x['propriedade'],'S+'+x['deslocamento_B'],672,x['IL672'])
        for x in data('atributos'):
            if x['tipo']=='jogador':register('Atributos',x['propriedade'],'A+'+x['deslocamento_base'],958,x['IL958'])
        for x in data('posicoes'):
            if x['tipo']=='jogador':register('Posições',x['propriedade'],'A+'+x['leitura'],844,x['IL844'])
        for x in data('contrato'):
            if x['rota']=='jogador' and x['sentido']=='R':register('Contrato',x['campo'],'C+'+x['delta_C'],356,x['IL_chamada'])
        for x in data('emprestimo'):
            if x['rid']=='363':register('Empréstimo',x['papel'],x['endereço'],363,x['IL'])
        for row in audit:
            if row[0]==v:row.extend(reads[row[1],row[2]])
    tab('perfis','build init tipo total vetor atributos',profiles)
    tab('gravacoes','build grupo campo endereco bytes RID IL auxiliar guarda curar suspensao inspirar exclusao alvo_clone endereco_R RID_R IL_R auxiliar_R',audit)
    print(len(scope),list(map(len,il)),len(routes),len(audit))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    gerar(original=p.parse_args().original)
