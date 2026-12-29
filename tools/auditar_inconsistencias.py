"""Consolidação editorial reproduzível da Fase 11.7."""
import csv,io,sys
from collections import Counter,defaultdict
from pathlib import Path
from league import load,check_image
if not __debug__:raise RuntimeError('Execute sem -O')
root=Path('inconsistencias')
def read(f):
    with open(f+'.csv',encoding='utf8',newline='') as fp:return list(csv.DictReader(fp))
def emit(f,h,rows):
    out=io.StringIO(newline='')
    w=csv.writer(out,lineterminator='\n')
    w.writerow(h.split());w.writerows(rows)
    p=root/(f+'.csv');data=out.getvalue().encode()
    if '--gerar' in sys.argv:p.write_bytes(data)
    assert p.read_bytes()==data,p
    print(f,len(rows))
m,c=load()
args=[a for a in sys.argv[1:] if a!='--gerar']
if args:check_image(Path(args[0])/'FMRTE.exe',args[1],c,sorted(m))
il={(n,i[3:]):(o,a,s) for n,v in c.items() for i,o,a,s in v}
assert len(il)==76520
reach={int(x['rid']):x['classe'] for x in read('alcance/metodos')}
prev={x['id']:x for p in ['player','coach'] for x in read(p+'/consolidacao/achados')}
assert len(prev)==42
members=defaultdict(list);links=read('inconsistencias/dependencias')
for x in links:members[x['destino']].append(x['origem'])
sev={'C':'crítica','A':'alta','M':'média','B':'baixa'}
status={'D':'divergência','R':'risco','L':'limitação'}
catalog=[];trace=[];compat=[];old=defaultdict(list);ids=set()
for line in (root/'revisao.txt').read_text().splitlines():
    if line.startswith('#'):continue
    i,g,obj,cause,effect,refs,src,doc,native,test=line.split('|')
    assert i not in ids and Path(doc,'README.md').exists(),i
    ids.add(i)
    for x in src.split():old[x].append(i)
    if refs=='@':refs=' '.join(dict.fromkeys(r for x in src.split() for r in prev[x]['RID_IL'].split()))
    for ref in refs.split():
        n,off=ref.split('/');n=int(n)
        assert (n,off) in il,(i,n,off)
        trace.append([i,n,'IL_'+off,m[n]['nome'],*il[n,off],reach[n]])
    if native:assert Path(native+'.csv').exists()
    builds=['44497','48774','52395','52512']
    if i=='S10':builds=['52395']
    for b in ('44497','48774','52395','52512'):
        support='fora do ramo' if b not in builds else 'CIL'
        if native and b in builds:support+=' + recorte nativo' if b=='52395' else ' / comparação nativa pendente'
        compat.append([i,b,support])
    catalog.append([i,sev[g[0]],status[g[1]],obj,cause,effect,' '.join(builds),refs,src,doc+'/README.md',native+'.csv' if native else '', ' '.join(members[i]),test])
assert set(old)==set(prev)
assert all(x['origem'] in ids and x['destino'] in ids and x['origem']!=x['destino'] for x in links)
assert len(set((x['origem'],x['destino']) for x in links))==len(links)
catalog.sort(key=lambda r:(list(sev.values()).index(r[1]),r[0]))
emit('catalogo','id gravidade natureza entidade causa impacto builds_CIL RID_IL fontes_anteriores mapa comparacao_52395 antecedentes teste_proposto',catalog)
emit('cil','id rid IL metodo opcode operando simbolo alcance',trace)
emit('builds','id build suporte',compat)
emit('origens','fonte registros RID_IL_original',[[x,' '.join(old[x]),prev[x]['RID_IL']] for x in sorted(prev)])
print(Counter(x[1] for x in catalog),Counter(x[2] for x in catalog))
assert len(catalog)==82 and len(links)==40
assert len(read('operacoes/divergencias'))==32 and len(read('operacoes/larguras'))==3
assert all(x['opcode_seguinte']=='pop' for x in read('operacoes/locais') if x['sentido']=='W')
assert len({x['destino'] for x in read('interface/auditoria/vazios')})==17
assert len(read('layouts/compatibilidade'))==725
# Rastrear todas as ocorrências dos efeitos transversais com tabelas independentes.
extra=[]
for b in ['44497','48774','52395','52512']:
    def subset(f):return [x for x in read(f) if x['build']==b]
    cl=subset('operacoes/coletivas')
    for i,rows in [('A05',[x for x in cl if x['alvo_clone']=='origem']),('A06',[x for x in cl if x['alvo_clone']=='destino' and not x['exclusao']])]:
        assert len(rows)==(18 if i=='A05' else 12)
        for r in rows:extra.append([i,b,r['escrita'],r['campo'],r['alvo_clone']])
    for x in subset('operacoes/divergencias'):
        i='P02' if x['escrita'].startswith('749/') else 'P07'
        assert x['escrita'].replace('IL_','') in next(r[7] for r in catalog if r[0]==i)
        extra.append([i,b,x['escrita'],x['campo'],x['perfil']+' '+x['origem']+' → '+x['destino']])
for r in read('operacoes/locais'):
    if r['sentido']=='W':extra.append(['M03','comum',r['rid']+'/'+r['IL'],r['nome'],'pop'])
for r in read('operacoes/interface'):
    if r['multiplicador']=='1':extra.append(['P06','comum',r['rid']+'/'+r['IL'],r['nome'],'multiplicador'])
for r in read('operacoes/larguras'):
    i={'OffsetAvaiablePercentage':'B04','GoalsScored':'L03','GoalsAllowed':'L04'}[r['campo']]
    extra.append([i,r['build'],r['escrita'],r['campo'],r['editor']+' de '+r['nativo']+' bytes'])
assert Counter(r[0] for r in extra)==dict(A05=72,A06=48,P02=16,P07=16,M03=262,P06=69,B04=1,L03=1,L04=1)
emit('ocorrencias','id build local campo observacao',extra)
