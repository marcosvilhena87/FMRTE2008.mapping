"""Auditoria independente dos pontos add_, rotas e ciclos. Use --gerar para atualizar."""
import csv,sys,io
from pathlib import Path
from collections import Counter,deque
from league import load,token,check_image
root=Path('interface')
dest=root/'auditoria'
def read(f):
    with (root/(f+'.csv')).open(encoding='utf8',newline='') as h:return list(csv.DictReader(h))
def emit(f,head,data):
    b=io.StringIO(newline='')
    w=csv.writer(b,lineterminator='\n')
    w.writerow(head.split())
    w.writerows(data)
    p=dest/(f+'.csv')
    if '--gerar' in sys.argv:p.write_bytes(b.getvalue().encode())
    assert p.read_bytes()==b.getvalue().encode(),p
    print(f,len(data))
m,c=load()
args=[x for x in sys.argv[1:] if x!='--gerar']
if args:check_image(Path(args[0])/'FMRTE.exe',args[1],c,sorted(m))
types={v['titular'] for v in m.values() if v['nome'].endswith('::InitializeComponent')}
core=sorted(n for n in m if m[n]['titular'] in types)
assert (len(types),len(core))==(21,446)
def key(s):return s.split('::')[-1]
def sites(n,k):return [i for i,o,a,s in c[n] if key(s)==k]
def ref(n):return [(r,i) for r,v in c.items() for i,o,a,s in v if a==token(n)]
events=read('eventos')
idx={(int(x['rid']),x['IL_inscricao']):x for x in events}
assert len(idx)==len(events)==715
empty=[];audit=[];counts=Counter()
for n in core:
    for j,(i,o,a,s) in enumerate(c[n]):
        if not o.startswith('call') or not key(s).startswith('add_'):continue
        x=idx.pop((n,i))
        h=int(x['handler'])
        f,d=c[n][j-2:j]
        assert f[:3]==(x['IL_funcao'],'ldftn',token(h))
        assert d[:2]==(x['IL_delegado'],'newobj') and key(s)[4:]==x['evento']
        ops=[op for _,op,_,_ in c[h] if op!='nop']
        assert (ops==['ret'])==(x['efeito']=='ret')
        row=[n,i,x['emissor'],s,h,m[h]['nome'],len(ops),x['efeito']]
        audit.append(row)
        if ops==['ret']:empty.append(row)
        counts[x['evento']]+=1
assert not idx and len(empty)==18 and len({r[4] for r in empty})==17
assert Counter(r[4] for r in empty).most_common(1)==[(570,2)]
assert len(set(r[4] for r in audit))==192
for name,data in [('inscricoes',audit),('vazios',empty)]:
    emit(name,'rid IL emissor acessor destino metodo operacoes_sem_nop efeito',data)
emit('frequencia','evento total vazios destinos',[[k,v,sum(key(r[3])=='add_'+k for r in empty),len({r[4] for r in audit if key(r[3])=='add_'+k})] for k,v in counts.most_common()])
def calls(n):return [(i,int(a[2:],16)&0xffffff) for i,o,a,s in c[n] if o in ('call','callvirt') and a.startswith('0x06')]
def path(n):
    q=deque([(n,'')]);seen={n}
    while q:
        r,p=q.popleft()
        for i,o,a,s in c[r]:
            if o.startswith('call') and key(s).startswith('WriteProcessMemory'):return p+str(r)+'/'+i+' → '+s
        for i,t in calls(r):
            if (r,i,t)==(1152,'IL_0032',5):
                assert sites(557,'saveRelation')==['IL_0039'] and sites(1154,'Add')
                t=557
            if t not in seen:
                seen.add(t);q.append((t,p+str(r)+'/'+i+' → '))
    return 'sem caminho direto'
routes=[]
for x in read('paginas'):
    n=int(x['auxiliar']);h=int(x['save'])
    assert sites(n,'Dispose')==[x['descarte']]
    assert sites(n,'Clear')==x['limpeza'].split()
    assert sites(n,'load')==[x['carregar']] and sites(n,'Add')==[x['adicionar']]
    assert all(sites(n,k) for k in ('TryParse','Dispose','Clear','Collect'))
    assert sites(n,'TryParse')<sites(n,'Dispose')<sites(n,'Clear')<sites(n,'Collect')
    assert [o for i,o,a,s in c[n] if o.startswith('bge')]==['bge.s']
    routes.append([x['grupo'],x['chave'],n,x['descarte'],x['limpeza'],x['load'],h,'ret' if h==5 else 'corpo',path(h)])
assert len(routes)==29 and sum(r[6]==5 for r in routes)==4
assert sum(r[-1]!='sem caminho direto' for r in routes)==25
emit('rotas','grupo chave auxiliar descarte limpar carga save efeito exemplo_estatico',routes)
dis=[]
for n in core:
    if key(m[n]['nome'])=='Dispose':
        dis.append([n,m[n]['nome'].split('::')[0],' '.join(sites(n,'components')),*[i+' '+s for i,o,a,s in c[n] if key(s)=='Dispose']])
assert len(dis)==21 and all(len(r)==5 for r in dis)
emit('descarte','rid tipo componentes recipiente base',dis)
assert sites(131,'save')==['IL_003A'] and sites(131,'set_Text')==['IL_004F']
assert [o for i,o,a,s in c[5] if o!='nop']==['ret']
assert not any(ref(n) for n in (580,582,588,589,6,262,421))
assert [t for i,t in calls(132) if t in (579,581,585)]==[581,579,585,581]
assert [n for n in c if sites(n,'get_InvokeRequired')]==[136]
assert not any(sites(n,k) for n in c for k in ('Join','CancelAsync','add_FormClosing'))
assert [r for r,i in ref(611)]==[587,606,607,608,609,610]
for n in [96,98,99]:
    assert sites(n,'WaitOne')<sites(n,'Increment')<sites(n,'ReleaseMutex')
    assert not sites(n,'get_Error') and not sites(n,'get_Cancelled')
for n in [104,106,107]:
    assert sites(n,'txtSearch') and sites(n,'listSearchResult') and not sites(n,'Invoke')
for n in (579,581):
    assert sites(n,'Combine')
assert not sites(583,'ScanProgressCompleted')
assert sites(166,'Clear')==['IL_000B','IL_001B'] and not sites(166,'panelEditor')
assert not sites(108,'fillTreeView') and sites(167,'fillTreeView')
assert sites(142,'Close') and not sites(165,'set_WindowState')
groups={'histórico':[108,166,167,170,171,1142,1143,60],'salvar':[131,5,1155,1152,557,1332],'pesquisa':[95,96,98,99,101,102,103,104,106,107],'carga':[86,132,133,134,135,136,137,579,580,581,582,583,585,586,587,590,591,607,608,609,611],'saída':[147,165,142,83,499,168]}
emit('fluxos','grupo rid metodo IL opcode operando simbolo',[[g,n,m[n]['nome'],*t] for g,ns in groups.items() for n in ns for t in c[n]])
print('10.1 OK')
