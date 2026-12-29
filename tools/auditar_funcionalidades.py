"""Fase 11.8. Matriz relacional de capacidades estáticas do FMRTE."""
import csv,io,sys
from collections import Counter,defaultdict,deque
from pathlib import Path
from league import load,check_image
if not __debug__:raise RuntimeError('Execute sem -O')
root=Path('funcionalidades')
def read(f):
    with open(f+'.csv',encoding='utf8',newline='') as fp:return list(csv.DictReader(fp))
def emit(name,h,rows):
    buf=io.StringIO(newline='')
    w=csv.writer(buf,lineterminator='\n');w.writerow(h.split())
    for row in rows:
        assert len(row)==len(h.split()),row
        w.writerow(row)
    data=buf.getvalue().encode();p=root/(name+'.csv')
    if '--gerar' in sys.argv:p.write_bytes(data)
    assert p.read_bytes()==data,p
    print(name,len(rows))
def join(xs):return ' '.join(map(str,sorted(set(xs))))
m,c=load()
args=[a for a in sys.argv[1:] if a!='--gerar']
if args:check_image(Path(args[0])/'FMRTE.exe',args[1],c,sorted(m))
def index(name):return {int(x['rid']):x for x in read(name)}
m=index('alcance/metodos');cov=index('common/cobertura')
assert len(m)==1421 and sum(map(len,c.values()))==76520
pos={(n,i) for n,v in c.items() for i,*_ in v}
reachable={n for n,x in m.items() if x['caminho']}
assert len(reachable)==1196
issues=defaultdict(set);ids={x['id'] for x in read('inconsistencias/catalogo')}
for x in read('inconsistencias/cil'):issues[int(x['rid'])].add(x['id'])
assert set.union(*issues.values())==ids and len(ids)==82
ev=defaultdict(list);events=[]
for x in read('interface/eventos'):
    n=int(x['handler']);a=int(x['rid']);i=x['IL_inscricao']
    assert (a,i) in pos
    ev[n].append(f"{a}/{i}")
    events.append([f'F{n:04}',a,i,x['titular'],x['emissor'],x['evento'],n,x['nome'],x['efeito'],int(a in reachable),int(n in reachable)])
assert len(events)==715 and len(ev)==192
emit('eventos','funcao origem IL titular emissor evento handler nome efeito origem_alcancavel handler_alcancavel',events)
edges=defaultdict(list);direct=defaultdict(set)
for x in read('alcance/arestas'):
    n=int(x['origem']);d=int(x['destino']);me=x['mecanismo']
    if x['habilitada']=='1' or (n not in reachable and me in ('call','callvirt','newobj')):
        direct[n].add(d)
        if me not in ('WinForms','CLR.cctor','ciclo.Dispose','Timer.Elapsed') :
            edges[n].append((d,x['IL'],me))
sites=defaultdict(list)
for x in read('layouts/compatibilidade'):
    n=int(x['rid']);assert (n,x['IL']) in pos
    sites[n].append(x)
assert sum(map(len,sites.values()))==725
def paths(n):
    seen={n:('', '', '')};q=deque([n])
    while q:
        a=q.popleft()
        for d,i,me in edges[a]:
            if d not in seen and (n not in reachable or d in reachable):
                seen[d]=(a,i,me);q.append(d)
    return seen
entries={}
for line in (root/'rotas.txt').read_text().splitlines():
    if line.startswith('#'):continue
    k,title,note,extra=line.split('|');n=int(k)
    assert n not in entries and set(extra.split())<=ids
    entries[n]=(title,note,extra)
for n in ev:
    if n not in entries:
        raw=m[n]['metodo'].split('::')[-1]
        label=raw
        for lo,hi,prefix in [(22,30,'Movimentos'),(379,393,'Posição'),(195,204,'Atributos técnicos'),(1123,1132,'Atributos de jogador')]:
            if lo<=n<=hi:label=prefix+' — '+raw.replace('btnPreset','').replace('btnPosition','').replace('btnPlayer','').replace('_Click','')
        entries[n]=(label,'','')
# Cobertura dos mecanismos e comandos sem depender de nomes de botões.
for n in [5,594,595,597,598,599,601,602,603,604,605,607,608,609,592,593,1341,1102,624,638,623,627,1090,1091,1092,109,283,611,134,135,136]:
    entries.setdefault(n,(m[n]['metodo'].split('::')[-1],'',''))
page_names={'staffDetails':'Dados técnicos','staffAttributes':'Atributos técnicos','staffContract':'Contrato técnico','staffRelations':'Relações técnicas','playerAndStaffDetails':'Dados híbridos','playerAndStaffAttributes':'Atributos híbridos','playerAndStaffPositions':'Posições híbridas','playerStaffPrefMoves':'Movimentos híbridos','playerAndStaffRelations':'Relações híbridas','playerDetails':'Dados do jogador','playerAttributes':'Atributos do jogador','playerPositions':'Posições','playersPrefMoves':'Movimentos','playerContract':'Contrato','playerRelations':'Relações','cloneCenter':'Clonagem','nationDetails':'Dados nacionais','clubPlayers':'Elenco','clubDetails':'Dados do clube','clubAffiliations':'Filiações','leagueStandings':'Classificação'}
limits={20:'P09',206:'C02',281:'K02 K05',578:'B05',1155:'R01',235:'L03 L04',234:'L01 L02',1138:'B02 B03',395:'P07',1134:'P05',423:'H03'}
pages=[];roots=set(entries)
for j,x in enumerate(read('interface/paginas'),1):
    a,l,s=map(int,(x['auxiliar'],x['load'],x['save']))
    assert (110,x['IL110']) in pos and (116,x['chamada']) in pos
    assert a in direct[116] and l in direct[a] and s in direct[131]
    roots.update([l,s])
    add='N01 N02 N03' if a==120 and x['grupo']!='c clube' else ''
    pages.append([f'P{j:02}',x['grupo'],page_names[x['chave']],x['chave'],x['IL110'],x['chamada'],a,x['controle'],l,s,'sem efeito próprio' if s==5 else 'implementado',join(set((limits.get(l,'')+' '+limits.get(s,'')+' '+add).split())-({'C02'} if x['grupo']!='s híbrido' else set()))])
emit('paginas','id perfil pagina chave IL110 IL116 auxiliar controle carga gravacao efeito_salvar pontos_de_atencao',pages)
assert len(pages)==29 and sum(r[9]==5 for r in pages)==4
roster={x['escrita'] for x in read('operacoes/coletivas') if x['build']=='44497'}
assert len(roster)==131
matrix=[];tree=[];back=defaultdict(set);builds=[]
for n in sorted(roots):
    x=m[n];title,note,extra=entries.get(n,(x['metodo'],'',''))
    if n in limits:extra+=' '+limits[n]
    state='sem caminho' if n not in reachable else 'evento' if n in ev else 'página' if n not in entries else 'interno ou entrada'
    effect='vazio' if x['vazio']=='1' else 'parcial' if note or n in limits else 'corpo'
    chain=paths(n);fid=f'F{n:04}'
    for d,(pred,i,me) in chain.items():
        tree.append([fid,d,pred,i,me]);back[d].add(fid)
    ops=[z for d in chain for z in sites.get(d,[])]
    if n in (1085,1144,1145,1146):
        ops=[z for z in ops if z['modo']=='R' or z['rid']+'/'+z['IL'] in roster]
        assert sum(z['modo']=='W' for z in ops)==131
    counts=Counter(z['modo'] for z in ops)
    for b in ('44497','48774','52395','52512'):
        hit=[z for z in ops if z['b'+b]!='fora do ramo']
        builds.append([fid,b,state,len(hit),len(ops)-len(hit),sum(z['modo']=='W' for z in hit),join(d for d in chain if sites.get(d)), '969 retorna −1' if b=='52395' and 969 in chain else ''])
    if n==131:assert counts['W']==262
    if n in (1085,1144,1145,1146):assert counts['W']==131
    if n in limits and not note:note='Ver '+limits[n]
    matrix.append([fid,title,n,x['metodo'],state,effect,note,join(ev.get(n,[])),x['caminho'],len(chain),counts['R'],counts['W'],join(issues[n]|set(extra.split())),join(set.union(*(issues[d] for d in chain))-issues[n]-set(extra.split()))])
emit('matriz','id funcao rid metodo acesso efeito limite eventos caminho metodos R W achados_diretos referencias_indiretas',matrix)
emit('dependencias','id rid predecessor IL mecanismo',tree)
emit('builds','id build acesso locais_no_ramo excluidos W rids_memoria ressalva',builds)
print(Counter(x[4] for x in matrix),Counter(x[5] for x in matrix))
methods=[];res=[];memory=[]
annex=[]
for n,x in sorted(m.items()):
    if not back[n]:
        role='residual sem caminho' if n not in reachable else 'ciclo de vida'
        if n in reachable:assert x['metodo'].endswith(('::Dispose','::.cctor'))
        code=f'X{n:04}'
        back[n].add(code)
        annex.append([code,n,x['metodo'],role,x['classe'],x['caminho'],join(issues[n])])
emit('anexo','id rid metodo perfil alcance caminho achados',annex)
print(Counter(r[3] for r in annex))
for n,x in sorted(m.items()):
    assert int(x['instrucoes'])==len(c.get(n,[]))
    loc='cil/listagens/%04d.il'%(((n-1)//50)*50+1) if c.get(n) else ''
    if loc:assert Path(loc).exists()
    row=[n,x['token'],x['metodo'],x['classe'],x['corpo'],x['vazio'],x['instrucoes'],loc,x['caminho'],join(back[n]),join(direct[n]),join(issues[n]),cov[n]['matrizes']]
    methods.append(row)
    if n not in reachable:res.append(row)
    for y in sites[n]:
        owners=set(back[n])
        if y['modo']=='W' and str(n)+'/'+y['IL'] not in roster:
            owners-={'F1085','F1144','F1145','F1146'}
        memory.append([n,y['IL'],y['modo'],y['servico'],y['bytes'],*[y['b'+v] for v in ('44497','48774','52395','52512')],join(owners),x['classe']])
header='rid token metodo alcance corpo vazio instrucoes arquivo caminho funcoes dependencias achados mapas'
emit('metodos',header,methods);emit('sem_caminho',header,res)
emit('memoria','rid IL modo servico bytes b44497 b48774 b52395 b52512 funcoes alcance',memory)
print('sem vínculo',len([r for r in methods if not r[9]]),len([r for r in memory if not r[9]]))
controls=read('interface/controles')
vis=[]
for x in controls:
    if x['Visible']=='0':vis.append([x['rid'],x['IL_criacao'],x['campo'],x['token'],'0','inicial, IL de criação'])
for n,v in sorted(c.items()):
    for j,(i,o,a,s) in enumerate(v):
        if s.endswith('::set_Visible'):
            h=v[j-2];k=v[j-1]
            name=h[3].split('::')[-1] if h[1]=='ldfld' else 'this' if h[1]=='ldarg.0' else '?'
            vis.append([n,i,name,h[2] if h[1]=='ldfld' else '',k[1][-1] if k[1] in ('ldc.i4.0','ldc.i4.1') else 'expr','setter'])
emit('visibilidade','rid IL campo token visivel mecanismo',vis)
bs={(x['rid'],x['IL']):x for x in read('interface/bindings')}
links=[]
for x in read('alcance/vinculos'):
    k=x['rid'],x['IL'];b=bs.get(k,{})
    assert (int(k[0]),k[1]) in pos
    links.append([*k,b.get('controle',''),b.get('propriedade',''),x['mecanismo'],x['classe'],x['propriedade'],x['get'],x['set'],join(back[int(k[0])])])
emit('vinculos','rid IL controle propriedade_UI mecanismo classe membro getter setter funcoes',links)
assert len(bs)==194 and len(links)==217
assert len(res)==225 and len(memory)==725
assert len([n for n in ev if m[n]['vazio']=='1'])==17
assert len([x for x in controls if x['Visible']=='0'])==12
assert all(r[9] for r in methods+memory)
assert {r[0] for r in memory if r[0] not in reachable}=={n for n in sites if sites[n] and n not in reachable}
assert sum(r[0] not in reachable for r in memory)==25
assert sum(r[0] not in reachable and r[2]=='W' for r in memory)==0
assert len(matrix)==311 and len(builds)==1244
assert len(matrix)==len({r[0] for r in matrix})
assert len([r for r in vis if r[5]=='setter'])==72
labels={r['chave']:r['PT'] for r in read('player/coletivas/idiomas')}
options=[]
for r in read('player/coletivas/exclusoes'):
    assert (1085,r['inicio1085']) in pos
    options.append(['F1085','exclusão',r['indice'],labels[r['chave']],r['inicio1085'],r['atribuicoes']])
for r in read('player/movimentos/presets'):
    n=int(r['rid']);assert (n,r['IL_constante']) in pos
    options.append([f'F{n:04}','predefinição',r['mascara'],r['botao'],r['IL_constante'],r['bits']])
for r in read('player/movimentos/bits'):
    options.append(['F0016','movimento',r['bit'],r['pt'],r['IL17'],r['situacao']])
assert len(options)==88
emit('opcoes','id tipo indice_ou_mascara nome IL detalhe',options)
# A presença de uma inscrição não demonstra que o controle estava visível.
cross=[]
for x in read('inconsistencias/cil'):
    n=int(x['rid'])
    cross.append([x['id'],n,x['IL'],join(back[n]),x['alcance']])
emit('achados','achado rid IL referencias_por_metodo alcance',cross)
assert len(cross)==237
old={x['fonte']:x['registros'].split() for x in read('inconsistencias/origens')}
entity=[]
for domain in ('player','coach'):
    for x in read(domain+'/consolidacao/funcional'):
        ns=list(map(int,x['RIDs'].split()))
        profile=x['perfil'] if domain=='player' else {'0':'técnico','1':'híbrido','2':'humano'}[x['tipo']]
        entity.append([x['build'],domain,profile,x['funcao'],x.get('situacao',''),x.get('efeito',x.get('comportamento')),x['RIDs'],join(n for n in ns if n not in reachable),join(i for k in x['achados'].split() for i in old[k])])
emit('pessoas','build dominio perfil funcao estado_na_fonte comportamento rids sem_caminho achados_11_7',entity)
tab=[]
for domain in ['club/consolidacao','nation','league']:
    for x in read(domain+'/funcional'):
        r=x.get('leitura',x.get('leituras',''));w=x.get('gravacoes',x.get('gravação',x.get('escrita','')))
        tab.append([x['build'],domain.split('/')[0],x.get('propriedade',x.get('campos')),x.get('endereco',x.get('origem','R+'+x.get('delta',''))),r,w,x.get('controle',x.get('coluna','')),x.get('observacao',x.get('conversao',''))])
emit('instituicoes','build dominio campo endereco leituras escritas controle nota',tab)
assert len(entity)==444 and len(tab)==320
assert {x[0] for x in entity}=={'44497','48774','52395','52512'}
