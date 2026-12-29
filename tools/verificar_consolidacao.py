"""Validação cruzada offline das etapas 04 a 04.13."""
from consolidar_player import *
from tempfile import TemporaryDirectory

def table(n):return rows(str(out/n))
with TemporaryDirectory() as d:
    gerar(Path(d))
    for f in Path(d).glob('*.csv'):
        assert f.read_bytes()==(out/f.name).read_bytes(),f
m,c=load()
assert len(m)==1421 and sum(bool(c[n]) for n in m)==1375
assert sum(map(len,c.values()))==76520
covered={int(x['RID']) for x in table('cobertura') if x['etapas']}
assert len(covered)==863 and sum(len(c[n]) for n in covered)==55606
assert len({x['tipo'] for x in table('cobertura') if x['universo']=='núcleo'})==26
assert len(table('complemento'))==8792
assert len({x['rid'] for x in table('complemento')})==61
assert len(table('referencias'))==89
index={(n,i):(o,a) for n in covered for i,o,a,s in c[n]}
issues=table('achados')
assert len(issues)==27 and all(None not in x and all(x.values()) for x in issues)
for x in issues:
    for anchor in x['RID_IL'].split():
        n,i=anchor.split('/')
        assert (int(n),'IL_'+i) in index,anchor
flows=table('funcional')
assert {k for x in flows for k in x['achados'].split()}=={x['id'] for x in issues}
assert len({(x['build'],x['perfil'],x['funcao']) for x in flows})==len(flows)==228
assert Counter(x['validador'] for x in table('validacao_tecnica'))=={'189':15,'210':25}
assert index[84,'IL_165C']==('ldftn',token(169))
assert index[169,'IL_0030'][1]==token(773)
assert index[609,'IL_0031'][1]==token(1174)
assert index[1085,'IL_0040'][0]=='stloc.2' and index[1085,'IL_0047'][0]=='stloc.3'
assert index[1085,'IL_00F2'][1]==index[1085,'IL_00F7'][1]
pairs=table('campos')
assert len(pairs)==1436
for v in profiles:
    def get(n):return [x for x in rows('player/'+n+'/auditoria') if x['build']==v]
    assert Counter((x['delta_R'],x['delta_W']) for x in table('comparacao') if x['build']==v)=={('0','0'):105,('292','292'):14,('236','236'):6,('236','0'):4}
    for kind in ('comum','híbrido'):
        h=kind=='híbrido'
        p='híbrido' if h else 'jogador'
        t='jogador-técnico' if h else 'jogador'
        sub=[x for x in pairs if x['build']==v and x['perfil']==kind]
        assert Counter(x['resultado'] for x in sub)=={'simétrico':193 if h else 133,'divergente':6 if h else 2,'só leitura':17 if h else 8}
        a={(x['grupo'],x['campo']):x for x in sub}
        assert len(a)==len(sub)
        def chk(g,f,base,r,w,ir,iw):
            y=a[g,f]
            assert [y[k] for k in ('origem','destino','IL_R','IL_W')]==[base+format(int(r),'+d'),base+format(int(w),'+d'),ir,iw],y
        for x in get('info'):
            if x['perfil']==p:chk('PlayerInfo',x['propriedade'],'P',x['inicio'],x['inicio'],x['IL715'],x['IL716'])
        for x in get('atributos'):
            if x['tipo']==p:chk('atributos',x['propriedade'],'A',x['deslocamento_base'],x['deslocamento_base'],x['IL958'],x['IL959'])
        for x in get('posicoes'):
            if x['tipo']==p:chk('posicoes',x['propriedade'],'A',x['leitura'],x['gravacao'],x['IL844'],x['IL845'])
        for x in get('personalidade'):
            if x['pessoa']==t:chk('Personalidade '+x['classe'],x['propriedade'],'S',x['deslocamento_B'],x['deslocamento_B'],x['IL672'],x['IL673'])
        bits=[x for x in get('movimentos') if x['tipo']==t]
        assert len(bits)==64 and sum(int(x['item_na_tela']) for x in bits)==48
        for x in bits:
            chk('PlayerInfo','PrefMoves','P',x['inicio_Int64'],x['inicio_Int64'],x['IL715'],x['IL716'])
            assert int(x['byte_relativo_P'])==int(x['inicio_Int64'])+int(x['bit'])//8
        for group in ('contrato','relacoes','lesoes','identidade','emprestimo'):
            for x in get(group):
                k=x['sentido']
                if group=='contrato':
                    if x['rota'] not in ([p,'híbrido via Coach'] if h else [p]):continue
                    g='Contrato Coach' if 'Coach' in x['rota'] else 'Contrato Player'
                    field,addr,i=x['campo'],'C+'+x['delta_C'],x['IL_chamada']
                elif group=='relacoes':
                    if x['rota']!=('híbrido via Player' if h else 'jogador') or not x['campo']:continue
                    g,field,addr,i='relacoes',x['campo'],x['endereço'],x['IL']
                elif group=='lesoes':
                    if x['rota']!=t or not x['marcador_exigido']:continue
                    g,field,addr,i='lesoes',x['endereco'],x['endereco'],x['IL']
                elif group=='identidade':
                    if x['rota'] not in (['Player híbrido','Coach híbrido'] if h else ['Player']) or x['campo'] not in ('primeiro','sobrenome','comum','país'):continue
                    g,field,addr,i=x['rota'].split()[0],x['campo'],'P+'+x['delta_P'],x['IL']
                else:
                    if h or x['rid']=='368':continue
                    g,field,addr,i='LoanContract',x['papel'],x['endereço'],x['IL']
                y=a[g,field]
                assert (y['RID_'+k],y['IL_'+k],y['origem' if k=='R' else 'destino'])==(x['rid'],i,addr),(x,y)
print('OK. 4 builds, 2 perfis, 228 rotas, 1436 linhas, 27 achados.')
