"""Fase 11.5. Somente metadados e CIL. Não acessa processos do jogo."""
import csv,io,sys
from collections import Counter,defaultdict,deque
from pathlib import Path
from league import load,token,check_image
if not __debug__:raise RuntimeError('Execute sem -O')
def read(p):
    with open(p+'.csv',encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def emit(file,head,data):
    out=io.StringIO(newline='')
    w=csv.writer(out,lineterminator='\n')
    w.writerow(head.split());w.writerows(data)
    p=Path('operacoes',file+'.csv')
    if '--gerar' in sys.argv:p.write_bytes(out.getvalue().encode())
    assert p.read_bytes()==out.getvalue().encode(),p
    print(file,len(data))
args=[x for x in sys.argv[1:] if x!='--gerar']
m,c=load()
if args:check_image(Path(args[0])/'FMRTE.exe',args[1],c,sorted(m))
builds=['44497','48774','52395','52512']
bcols=dict(zip(builds,['v800','v801','v802a','v802b']))
def rid(a):return int(a[4:],16)
def nm(n):return m[n]['nome'].split('::')[-1]
def key(n,i):return int(n),i
def label(k):return str(k[0])+'/'+k[1] if k else ''
def parse(s):return key(*s.split('/'))
def sign(a):return f'{int(a):+d}'
width={594:'texto',595:'2×Length',597:'1',598:'2',599:'4',601:'8',602:'8',603:'4',604:'2',605:'1'}
sites={(n,i):rid(a) for n,v in c.items() for i,o,a,s in v if o in ('call','callvirt') and a.startswith('0x06') and 594<=rid(a)<=605}
prior={key(x['rid'],x['IL']):int(x['servico']) for x in read('memoria/consumidores') if 594<=int(x['servico'])<=605}
assert sites==prior and len(sites)==725
def mode(k):return 'R' if sites[k]<602 else 'W'
writes={k for k in sites if mode(k)=='W'}
assert len(writes)==262 and writes=={key(x['rid'],'IL_'+x['IL']) for x in read('cobertura_cil/gravacoes')}
reach={int(x['rid']):x for x in read('alcance/metodos')}
offsets={x['campo']:x for x in read('memoria/offsets')}
def off(b,k):return int(offsets[k][bcols[b]])
addresses=defaultdict(set);tags=defaultdict(set);pairs=[];opposite=defaultdict(set)
def address(b,k,expr,aux,source,field='',size=''):
    assert sites[k]==int(aux) and expr and (not size or size==width[sites[k]]),(b,k,expr,size)
    addresses[b,k].add(expr)
    tags[b,k].add(source+(':'+field if field else ''))
def pair(b,group,profile,field,r,w,src,dst,sz,note=''):
    assert mode(r)=='R' and sz==width[sites[r]],(group,r,sz)
    if w:
        assert w in writes and width[sites[w]]==sz and src in addresses[b,r] and dst in addresses[b,w],(b,group,r,w,src,dst)
        opposite[b,w].add(r);opposite[b,r].add(w)
    state='somente R' if not w else 'igual' if src==dst else 'divergente'
    pairs.append([b,group,profile,field,sz,label(r),src,label(w),dst,state,note])
    return state
for x in read('player/consolidacao/campos'):
    b=x['build'];r=key(x['RID_R'],x['IL_R']);w=key(x['RID_W'],x['IL_W']) if x['RID_W'] else None
    address(b,r,x['origem'],x['aux_R'],'Player',x['campo'],x['bytes'])
    if w:address(b,w,x['destino'],x['aux_W'],'Player',x['campo'],x['bytes'])
    z=pair(b,'Player/'+x['grupo'],x['perfil'],x['campo'],r,w,x['origem'],x['destino'],x['bytes'])
    assert {'igual':'simétrico','divergente':'divergente','somente R':'só leitura'}[z]==x['resultado']
for x in read('coach/auditoria'):
    k=key(x['RID'],x['IL'])
    assert mode(k)==x['sentido']
    address(x['build'],k,x['base']+sign(x['delta']),x['auxiliar'],'Coach'+x['tipo'],x['campo'],x['bytes'])
for x in read('coach/pares'):
    r=key(x['RID_R'],x['IL_R']);w=key(x['RID_W'],x['IL_W']) if x['RID_W'] else None
    expr=x['base']+sign(x['delta'])
    pair(x['build'],'Coach/'+x['grupo'],x['tipo'],x['campo'],r,w,expr,expr if w else '',x['bytes'])
for source in ['club','nation','league']:
    for x in read(source+'/operacoes'):
        k=key(x['rid'],x['IL'])
        assert mode(k)==x['modo']
        address(x['build'],k,x['endereco'],x['funcao'],source,x.get('campo','').split('::')[-1],x.get('bytes'))
for x in read('club/consolidacao/funcional'):
    for w in x['gravacoes'].split():
        for r in x['leituras'].split():
            pair(x['build'],'Club/Team','',x['campos'],parse(r),parse(w),x['endereco'],x['endereco'],x['bytes'],x['observacao'])
for x in read('nation/funcional'):
    if x['gravação'] and x['gravação'].startswith('541/'):
        w=parse(x['gravação'])
        pair(x['build'],'Nation','',x['propriedade'],parse(x['leitura']),w,x['origem'],x['origem'],width[sites[w]],x['controle'])
for x in read('league/funcional'):
    if x['escrita']:
        w=parse(x['escrita']);expr='R+'+x['delta']
        pair(x['build'],'Standing','',x['propriedade'],parse(x['leitura']),w,expr,expr,width[sites[w]],x['coluna'])
for x in read('coach/resolucao'):
    address(x['build'],key(x['RID'],x['IL']),x['endereco'],x['leitor'],'Persons')
for p in ('identidade','lesoes','emprestimo'):
    for x in read('player/'+p+'/auditoria'):
        expr='P'+sign(x['delta_P']) if p=='identidade' else x.get('endereco',x.get('endereço'))
        address(x['build'],key(x['rid'],x['IL']),expr,x['auxiliar'],p,x.get('campo',x.get('papel','')),x['bytes'])
# Complemento dos endereços de listas, pesquisa e resolutores.
selectors={int(x['perfil']):int(x['valor_ou_referencia']) for x in read('memoria/seletores') if x['rid']=='758'}
screen={'IL_0054':('023DD7CC',[0]),'IL_0040':('019043DC',[1]),'IL_002C':('0191C57C',[2,3])}
for j,b in enumerate(builds):
    for n in [367,587,757,759,760,764,765,766,767,768,769,770,771,780,781,782,783,784,785,786,1098]:
        keys=sorted(k for k in sites if k[0]==n)
        if n==1098:
            for k in keys:
                value,app=screen[k[1]]
                if j in app:address(b,k,'0x'+value,599,'tela')
            continue
        if n==367:seq=['P+396','D(P+396)']
        elif n in (587,757):seq=[str(selectors[j])]+([str(selectors[j]+4)] if n==757 else [])
        elif n in (770,771):
            arg='N'+sign(off(b,'0x040002EF'))
            seq=[arg,'D('+arg+')+8','D(D('+arg+')+8)']
        else:
            seq=['V+4i'] if n<784 else []
            if n!=781:
                seq+=['P'+sign(off(b,a)) for i,o,a,s in c[n] if o=='ldsfld' and a in offsets and not s.endswith('::OffsetNames')]
        assert len(seq)==len(keys),(n,seq,keys)
        for k,expr in zip(keys,seq):address(b,k,expr,sites[k],'CIL',nm(n))
    assert all(opposite[b,k] for k in writes),[k for k in writes if not opposite[b,k]]
    omitted=[k for k in sites if not addresses[b,k]]
    assert len(omitted)==8 and all(n in (1098,1099) for n,i in omitted),omitted
print(Counter(x[9] for x in pairs),Counter((mode(k),bool(reach[k[0]]['caminho'])) for k in sites))
stack={}
for f in sorted(Path('cobertura_cil').glob('instrucoes_*.csv')):
 for r in read(str(f)[:-4]):stack[int(r['rid']),'IL_'+r['IL']]=r
ix={(n,i):j for n,v in c.items() for j,(i,*_) in enumerate(v)}
def at(k):return c[k[0]][ix[k]]
def source(k):return [(k[0],'IL_'+a) for a in stack[k]['fontes'].split()]
def after(k):return c[k[0]][ix[k]+1]
def origins(k):
    v=at(k);op=v[1]
    if op.startswith(('ldloc','ldarg','ldc.')):return v[0]+'/'+op+(' '+v[2] if v[2] else '')
    operands=[origins(j) for j in source(k)]
    return v[0]+'/'+(v[3].split('::')[-1] or op)+('('+','.join(operands)+')' if operands else '')
def access(k):
    n,i=k
    x=at(source(k)[1]) if mode(k)=='W' else after(k)
    if n in (761,762,763):
        x,=[c[747][p+1] for p,v in enumerate(c[747]) if v[2]==token(n)]
    if x[1] in ('stfld','ldfld','stsfld','ldsfld'):return x[2]
    if x[1] in ('call','callvirt') and x[2].startswith('0x06') and x[3].split('::')[-1].startswith(('set_','get_')):
        fields={a for _,o,a,_ in c[rid(x[2])] if o in ('ldfld','stfld')}
        if len(fields)==1:return fields.pop()
    return ''
def join(v):return ' | '.join(sorted(set(v)))
fieldnames={x['token']:x['nome'] for x in read('inventario/campos')}
for w in writes:
    assert access(w)
    for b in builds:
        for r in opposite[b,w]:
            assert access(r)==access(w),(r,w,access(r),access(w))
meta={rid(x['token']):x for x in read('inventario/metodos')}
details=[];services=[]
for t in sorted(width):
    reader=1411 if t<602 else 1412 if t==605 else 1413
    native=1417 if reader==1411 else 1418
    def uses(n,d):return [i for i,o,a,s in c[n] if a==token(d)]
    il,=uses(t,reader);nt,=uses(reader,native)
    assert after((reader,nt))[1]=='pop'
    services.append([t,meta[t]['assinatura'],width[t],sum(v==t for v in sites.values()),il,reader,nt,native,after((reader,nt))[0],join(uses(t,1409)),join(uses(t,1410))])
for k,t in sorted(sites.items()):
    n,i=k;field=access(k);step=after(k)
    if mode(k)=='W':assert step[1]=='pop'
    details.append([n,i,m[n]['nome'],mode(k),t,nm(t),width[t],origins(source(k)[0]),origins(source(k)[1]) if len(source(k))>1 else '',step[0],step[1],field,fieldnames.get(field,''),reach[n]['classe'],reach[n]['caminho']])
emit('locais','rid IL metodo sentido auxiliar servico bytes fonte_endereco fonte_segundo_argumento IL_seguinte opcode_seguinte campo nome alcance caminho',details)
emit('servicos','rid assinatura bytes locais IL_intermediario intermediario IL_nativa nativa IL_pop_nativo abrir fechar',services)
def expand(b,g,profile,exp):
    if not exp:return ''
    if g.startswith(('Player/','Coach/')):
        common=profile=='comum'
        roots={'P':'P','B':'D(P+48)','A':'D(P'+sign(off(b,'0x04000309' if common else '0x04000308'))+')',
               'T':'D(P'+{'0':'-8','1':'-16','2':'-624'}.get(profile,'-16')+')',
               'S':'D(P+440)' if common else 'D(P+204)','R':'D(P+396)' if common else 'D(P+160)',
               'H':'D(P+444)' if common else 'D(P+208)'}
        roots.update(C='D('+roots['R']+')',L='D('+roots['R']+'+4)',E='D('+roots['H']+'+4)+8i')
    else:
        roots={'C':'D(T+56)','A':'D(D(D(T+56)+308)+4i)','F':'D(D(T+56)+284)','T':'T','S':'D(T+108)','N':'D(T+56)','R':'D(D(D(L+208))+52)+80j'}
    return roots[exp[0]]+exp[1:]
summary=defaultdict(set)
for p in pairs:
    b,g,profile,f,sz,r,src,w,dst,z,note=p
    p.extend([expand(b,g,profile,src),expand(b,g,profile,dst)])
    if w:summary[b,parse(w)].add(z)
emit('pares','build dominio perfil campo bytes leitura origem escrita destino resultado nota cadeia_R cadeia_W',pairs)
for b in builds:
    rows=[]
    for k,t in sorted(sites.items()):
        n,i=k
        state='fora do ramo' if not addresses[b,k] else 'sem caminho' if not reach[n]['caminho'] else 'potencial'
        rows.append([n,i,mode(k),t,width[t],state,join(addresses[b,k]),join(tags[b,k]),join(label(u) for u in opposite[b,k]),join(summary[b,k])])
    emit('build_'+b,'rid IL sentido auxiliar bytes estado enderecos evidencias contrapartes simetria_W',rows)
print(Counter(tuple(sorted(summary[builds[0],w])) for w in writes))
# As rotas de comando são possíveis, não uma execução de todos os ramos.
edges=defaultdict(list)
for e in read('alcance/arestas'):
    if e['habilitada']=='1' and e['mecanismo'] in ('call','callvirt','virtual','newobj'):
        edges[int(e['origem'])].append((int(e['destino']),e['IL']))
def route(start):
    paths={start:str(start)}
    todo=deque([start])
    while todo:
        z=todo.popleft()
        for t,i in edges[z]:
            if t not in paths:
                paths[t]=paths[z]+'/'+i+' → '+str(t)
                todo.append(t)
    return paths
routes=[]
for start in (131,1085,1144,1145,1146):
    paths=route(start)
    for writer,count in sorted(Counter(n for n,i in writes).items()):
        if writer in paths:routes.append([start,nm(start),writer,nm(writer),count,paths[writer]])
emit('rotas','acao evento gravador metodo locais caminho',routes)
print('rotas',Counter(r[0] for r in routes))
fieldprop=defaultdict(list)
for x in read('estrutura/pares'):
    if x['perfil']=='campo compartilhado':
        for f in x['comuns'].split():fieldprop[f].append((x['nome'],rid(x['get_add']),rid(x['set_remove'])))
bindings=defaultdict(set);consumers=defaultdict(set);scaled=set()
controls={(x['rid'],x['membro']):x['controle'] for x in read('interface/bindings')}
for x in read('alcance/vinculos'):
    for s in ['get','set']:
        if x[s]:
            ctrl=controls.get((x['rid'],x['propriedade']),x['mecanismo']+'.'+x['propriedade'])
            bindings[int(x[s])].add(x['rid']+'/'+x['IL']+' '+ctrl)
for x in read('preferencias/consolidacao/atributos'):
    k=parse(x['escrita']);scaled.add(k)
    assert k in writes and parse(x['leitura']) in opposite[x['build'],k]
for x in read('preferencias/consolidacao/contratos'):
    if x['escrita'] and '/IL_' in x['escrita']:
        k=parse(x['escrita'])
        assert k in writes
        bindings[k].add('281/'+x['IL281']+' '+x['controle']+' '+x['moeda'])
ui={int(x['rid']) for x in read('interface/metodos')}
for n in ui:
    for i,o,a,s in c.get(n,[]):
        if o in ('call','callvirt') and a.startswith('0x06'):consumers[rid(a)].add(str(n)+'/'+i)
        if o in ('stfld','ldfld'):consumers[a].add(str(n)+'/'+i+' '+o)
def summary_ops(n):
    return ' '.join(i+'/'+(s.split('::')[-1] if s else op) for i,op,a,s in c[n] if op.startswith(('conv.','call')) or op in ('mul','div','add','sub','and','or'))
trace=[]
for w in sorted(writes):
    a=access(w);acc=fieldprop[a]
    bnd=set(bindings[w]);uses=set(consumers[a]);ops=[]
    for prop,g,h in acc:
        bnd.update(bindings[g]|bindings[h]);uses.update(consumers[g]|consumers[h])
        for t in (g,h):
            if summary_ops(t):ops.append(str(t)+' '+summary_ops(t))
    trace.append([*w,a,fieldnames[a],join(f'{p} {g}/{h}' for p,g,h in acc),join(bnd),join(uses),join(ops),int(w in scaled),join(str(r[0]) for r in routes if r[2]==w[0])])
emit('interface','rid IL campo nome propriedade_get_set vinculo_ou_conversao referencias_UI operacoes_acessores multiplicador acoes',trace)
print('interface',len(scaled),Counter((bool(x[5]),bool(x[6])) for x in trace),[(x[0],x[3]) for x in trace if not x[5] and not x[6]][:24])
collect=[]
for x in read('player/coletivas/gravacoes'):
    b=x['build'];w=key(x['RID'],x['IL']);r=key(x['RID_R'],x['IL_R'])
    assert w in writes and r in opposite[b,w] and x['endereco'] in addresses[b,w]
    assert x['bytes']==width[sites[w]]
    collect.append([b,label(w),x['campo'],x['endereco'],x['guarda'],x['curar'],x['suspensao'],x['inspirar'],x['alvo_clone'],x['exclusao'],int(w in scaled)])
emit('coletivas','build escrita campo endereco guarda curar remover_suspensao inspirar alvo_clone exclusao multiplicador',collect)
assert len(scaled)==69 and len(collect)==524 and len(routes)==44
assert all(r[5] or r[6] for r in trace)
for b in builds:
    states=defaultdict(set)
    for x in pairs:
        if x[0]==b and x[7]:states[x[7]].add(x[9])
    assert Counter(map(lambda s:tuple(sorted(s)),states.values()))=={('igual',):256,('divergente',):2,('divergente','igual'):4}
    assert len({r for w in writes for r in opposite[b,w]})==267
emit('divergencias','build grupo perfil campo bytes leitura origem escrita destino resultado nota cadeia_R cadeia_W',[x for x in pairs if x[9]=='divergente'])
eh=read('cil/excecoes')
interop=[]
for n,v in sorted(c.items()):
    for i,o,a,s in v:
        if o in ('call','callvirt') and a.startswith('0x06') and rid(a) in range(1409,1421):
            handlers=join(x['tipo']+' '+x['handler_inicio'] for x in eh if x['metodo']==token(n) and x['try_inicio']<=i<x['try_limite'])
            interop.append([n,i,nm(n),rid(a),nm(rid(a)),*after((n,i))[:2],handlers,reach[n]['classe']])
emit('interop','rid IL origem alvo metodo proximo opcode protecao_local alcance',interop)
# Exemplos aritméticos em memória local, sem executar o editor.
tests=[]
for x in read('league/consolidacao/larguras')+[dict(build='52395',campo='OffsetAvaiablePercentage',leitura='1024/IL_0080',escrita='1023/IL_0060',bytes_editor='1',bytes_nativos='4',VA_nativa='CC7B94')]:
    if x['build']!='52395' or not x['escrita']:continue
    r,w=parse(x['leitura']),parse(x['escrita'])
    assert r in opposite['52395',w] and width[sites[w]]==x['bytes_editor']
    if x['bytes_nativos']==x['bytes_editor']:continue
    n=int(x['bytes_nativos']);sz=int(x['bytes_editor'])
    buf=bytearray((356).to_bytes(n,'little'))
    old=int.from_bytes(buf[:sz],'little')
    buf[:sz]=(50).to_bytes(sz,'little')
    tests.append([x['build'],x['campo'],label(r),label(w),sz,n,x['VA_nativa'],356,old,50,int.from_bytes(buf,'little')])
assert len(tests)==3 and all(t[-1]==306 for t in tests)
emit('larguras','build campo leitura escrita editor nativo VA inicial leitura_sintetica enviado final_sintetico',tests)
