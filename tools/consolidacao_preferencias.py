"""Fase 09.1. Cruzamentos independentes de preferências e matrizes das entidades."""
import csv
from collections import Counter,defaultdict
from pathlib import Path
from verificar_preferencias import dialog
from league import load,rows,token,rid,versoes
out=Path('preferencias/consolidacao')

def scenarios(c):
    handlers={rid(x['metodo']):x for x in rows('preferencias/excecoes') if x['tipo']=='catch'}
    for fault in ('cancelar','normal','Delete','WriteString','Write','WriteXml','idioma ausente','idioma inválido','config inválida','config ausente'):
        state=dict(disco='anterior',idioma='anterior',painel='aberto',config='anterior',ui='anterior')
        trace=[]
        def walk(n):
            code=c[n]
            pos={t[0]:j for j,t in enumerate(code)}
            pc=0
            result=None
            count=2
            for _ in range(300):
                i,o,a,s=code[pc]
                pc+=1
                k=s.split('::')[-1]
                if o=='ret':return result
                if o in ('br.s','leave.s'):pc=pos[a]
                elif o in ('brfalse.s','brtrue.s','bne.un.s','bge.s'):
                    if o=='bge.s':jump=count>0
                    elif o=='bne.un.s':jump=fault=='cancelar'
                    else:jump=bool(result)==(o=='brtrue.s')
                    if jump:pc=pos[a]
                elif o.startswith('br') or o.startswith('leave'):raise AssertionError((n,i))
                elif o in ('ldc.i4.0','ldc.i4.1') and n in (623,638,639,625):
                    result=o=='ldc.i4.1'
                elif o=='stsfld':
                    state[{'_Conf':'config','_Lang':'idioma'}[k]]='padrão'
                elif o in ('call','callvirt'):
                    trace.append(f'{n}/{i}')
                    try:
                        if k=='ShowDialog':
                            cfg={}
                            ctl=dict(cmbLang=0,files=['pt.xml'],cmbCurrency=0,chkDebug=True,cmbAttributesVal=0)
                            saved=dialog(c[69 if fault=='cancelar' else 68],cfg,ctl,False)
                            if saved:
                                state['config']='nova'
                                state['retorno']=walk(639)
                        elif k=='Exists':
                            result=state['disco']!='ausente' if n!=623 else fault!='idioma ausente'
                        elif k=='Delete':
                            if fault==k:raise OSError()
                            state['disco']='ausente'
                        elif k=='WriteFile':walk(442)
                        elif k in ('WriteString','WriteXml') and fault==k:raise OSError()
                        elif k=='Write':
                            state['disco']='incompleto' if fault==k else 'nova'
                            if fault==k:raise OSError()
                        elif k=='Dispose' and n==168 and i=='IL_003B':count-=1
                        elif k=='Clear':state['painel']='limpo'
                        elif k=='loadLanguage':walk(115)
                        elif k=='changeLang':result=walk(625)
                        elif k=='loadFile':result=walk(623)
                        elif k=='ReadXml':
                            key='idioma' if n==623 else 'config'
                            if fault==('idioma inválido' if n==623 else 'config inválida'):
                                state[key]='parcial'
                                raise OSError()
                            state[key]='nova' if n==623 else state['disco']
                        elif k=='loadControlsStrings' and n==115:state['ui']='nova'
                    except OSError:
                        h=handlers.get(n)
                        if not h or not h['try_inicio']<=i<h['try_limite']:raise
                        pc=pos[h['handler_inicio']]
            raise AssertionError(n)
        walk(168)
        before=state.copy()
        state['config']='padrão'
        if fault=='config ausente':state['disco']='ausente'
        if fault in ('Write','config inválida'):state['disco']='inválida'
        if fault=='Write':
            # Arquivo incompleto pode falhar em pontos diversos. Não escolher um parser específico.
            state['config']='indeterminada'
        else:walk(638)
        yield [fault,before.get('retorno',''),*[before[k] for k in ('disco','config','idioma','ui','painel')],state['config'],' '.join(trace)]

def gerar(dest=out):
    dest.mkdir(parents=True,exist_ok=True)
    def tab(file,head,data):
        with (dest/(file+'.csv')).open('w',newline='',encoding='utf8') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(head.split())
            w.writerows(data)
    m,c=load()
    tab('persistencia','cenario retorno639 disco_apos_dialogo config_ativa idioma_ativo rotulos painel config_apos_638 chamadas',scenarios(c))
    data=[]
    for x in rows('preferencias/idiomas'):
        k,p,e=x['chave'],x['PT'],x['EN']
        flags=[]
        if not k:flags.append('chave_vazia')
        if x['presente']!='ambos':flags.append('só_'+x['presente'])
        elif p==e:flags.append('idêntico')
        elif p.strip()==e.strip():flags.append('igual_após_trim')
        if p!=p.strip() or e!=e.strip():flags.append('espaço_externo')
        if p.count('&')!=e.count('&'):flags.append('atalho_diferente')
        if len(x['nome_candidato'].split())>1:flags.append('nome_repetido')
        if not x['literal'] and not x['nome_candidato']:flags.append('sem_vínculo_direto')
        if x['literal'] and x['presente']!='ambos':flags.append('consulta_incompleta')
        data.append([k,p,e,' '.join(flags),x['literal'],x['nome_candidato'],x['setString']])
    tab('traducoes','chave PT EN marcadores consultas nomes criacao',data)
    print(Counter(v for x in data for v in x[3].split()))
    assert len(data)==550 and [x[0] for x in data if 'consulta_incompleta' in x[3]]==['6019']
    # Parear pelo controle, não pelo nome Salario, que aparece em dois objetos.
    legs={}
    for n in (279,281):
        for j,(i,o,a,s) in enumerate(c[n]):
            if a not in (token(1093),token(1094)):continue
            ctx=c[n][j-8:j]
            ctrl=next(z[3].split('::')[-1] for z in ctx[::-1] if '::txt' in z[3])
            acc=c[n][j-1 if n==279 else j+1]
            legs[ctrl,rid(a),n]=(i,rid(acc[2]),acc[3].split('_')[-1])
    assert len(legs)==24
    assert [(n,i) for n in c for i,o,a,s in c[n] if a=='0x0400018E']==[(365,'IL_0065')]
    assert {n for n in c for i,o,a,s in c[n] if a=='0x0400017C'}=={350,351}
    paths={}
    for x in rows('player/contrato/auditoria'):
        if x['rota']=='jogador':
            paths[int(x['build']),False,x['campo'].lower(),x['sentido']]=('C+'+x['delta_C'],x['rid']+'/'+x['IL_chamada'])
    for x in rows('player/emprestimo/auditoria'):
        if x['papel'] in ('salario','agreedPrice'):
            paths[int(x['build']),True,x['papel'].lower(),x['sentido']]=(x['endereço'],x['rid']+'/'+x['IL'])
    money=[]
    for ctrl,r,n in sorted(legs):
        if n!=281:continue
        il,get,name=legs[ctrl,r,279]
        iw,setter,other=legs[ctrl,r,281]
        assert name==other and setter==get+1
        loan=ctrl.startswith('txtLoan')
        for build in versoes:
            pair=[paths.get((build,loan,name.lower(),mode),('','')) for mode in 'RW']
            assert pair[0][0]==pair[1][0] and (not pair[1][1])==(name=='GoalBonus')
            money.append([build,ctrl,name,'EUR' if r==1093 else 'USD',r,il,get,iw,setter,pair[0][0],pair[0][1],pair[1][1]])
    tab('contratos','build controle campo moeda conversor IL279 getter IL281 setter destino leitura escrita',money)
    assert len(money)==48 and sum(bool(x[-1]) for x in money)==40
    scales={int(x['rid']) for x in rows('preferencias/escalas')}
    attrs={}
    for group,file in [('Player','player/atributos/mapa'),('Coach','coach/atributos')]:
        for x in rows(file):
            g=int(x['get'])
            assert (g in scales)==(x.get('escala','1')=='1')
            if g not in scales:continue
            assert int(x['set'])==g+1 and g+1 in scales
            assert c[g][1][2]==c[g+1][-2][2]==x.get('token_campo',x['campo'])
            assert [t[1] for t in c[g]]=='ldarg.0 ldfld ldsfld callvirt div conv.u1 ret'.split()
            assert [t[1] for t in c[g+1]]=='ldarg.0 ldarg.1 ldsfld callvirt mul conv.u1 stfld ret'.split()
            attrs[group,x['propriedade']]=[x['controle'],g,g+1,c[g][1][2]]
    assert len(attrs)==69
    traces=[]
    for x in rows('player/atributos/auditoria'):
        name=x['propriedade']
        traces.append([x['build'],'Player',x['tipo'],name,*attrs['Player',name],x['deslocamento_base'],'958/'+x['IL958'],'959/'+x['IL959']])
    pairs=defaultdict(dict)
    for x in rows('coach/auditoria'):
        if x['grupo']=='CoachAttributes' and ('Coach',x['campo']) in attrs:
            pairs[x['build'],x['tipo'],x['campo']][x['sentido']]=x
    for (b,t,name),pair in pairs.items():
        assert pair['R']['delta']==pair['W']['delta']
        traces.append([b,'Coach',t,name,*attrs['Coach',name],pair['R']['delta'],'1315/'+pair['R']['IL'],'1316/'+pair['W']['IL']])
    assert len(traces)==612 and len(set(tuple(t[:4]) for t in traces))==612
    tab('atributos','build entidade tipo atributo controle getter setter token delta leitura escrita',traces)
    tab('precisao','fator interno exibido sem_setter com_setter perda',([f,v,v//f,v,v//f*f,v%f] for f in (1,5) for v in range(256)))
    rates=[float(t[2]) for t in c[1101] if t[1]=='ldc.r8']
    tab('valores','moeda GBP exibido inversa reaplicacao excesso',([cur,v,round(v*r),round(round(v*r)/r),round(round(v*r)*r),round(round(v*r)*r)-v] for cur,r in zip(['EUR','USD'],rates) for v in (0,1,2,10,50,100,10000,1000000)))
if __name__=='__main__':gerar()
