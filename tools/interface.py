"""Fase 10. Projeções das instruções WinForms originais."""
from league import load,rows,token,rid,numero,check_image,Path
from collections import Counter,defaultdict
import csv,sys
out=Path('interface')
def mapa(dest):
    """Diagrama técnico do desenho inicial. Não reproduz recursos do editor."""
    import xml.etree.ElementTree as E
    with (dest/'controles.csv').open(encoding='utf8',newline='') as f:
        items={x['campo']:x for x in csv.DictReader(f) if x['rid']=='84'}
    svg=E.Element('svg',xmlns='http://www.w3.org/2000/svg',viewBox='0 0 1080 770',width='1080',height='770')
    def box(x,y,w,h,color,line='none'):
        return E.SubElement(svg,'rect',x=str(x),y=str(y),width=str(w),height=str(h),fill=color,stroke=line,rx='3')
    def text(x,y,label,size=14,color='#143652',align='middle'):
        el=E.SubElement(svg,'text',x=str(x),y=str(y),fill=color)
        el.attrib.update({'font-family':'DejaVu Sans, sans-serif','font-size':str(size),'text-anchor':align})
        el.text=label
    box(0,0,1080,770,'#f4f7fa')
    text(46,36,'frmMain   /   Geometria inicial e eventos de clique',23,align='start')
    text(46,61,'RID 84     •     área cliente 986 × 588     •     coordenadas anteriores ao ajuste do Windows',14,align='start')
    def rect(name):
        a=items[name]
        x=y=0
        b=a
        while b['pai']:
            x+=int(b['x'])
            y+=int(b['y'])
            b=items[b['pai']]
        return 46+x,84+y,int(a['largura']),int(a['altura'])
    with (dest/'eventos.csv').open(encoding='utf8') as f:
        click={x['emissor']:x['handler'] for x in csv.DictReader(f) if x['rid']=='84' and x['evento']=='Click'}
    for name in ('this','panelTopBar','panelToolBar','topBarSubPanel','panelEditType','tabControl1','tabEditor','panelEditor','statusBar','treeView','listItems','listSearchResult','txtSearch','clickTitle','clickableNation','clickableClub',*click):
        x,y,w,h=rect(name)
        dark=name in click or name=='statusBar'
        color='#135f72' if dark else '#f8e7c9' if name=='listSearchResult' else '#e0ecf7' if name in ('panelTopBar','tabEditor','panelToolBar','topBarSubPanel') else '#ffffff'
        el=box(x,y,w,h,color,'#91aabe')
        E.SubElement(el,'title').text=name+' '+items[name]['IL_adicao']
        if name in ('this','panelTopBar','panelToolBar','panelEditType','tabControl1','tabEditor'):continue
        label=click.get(name,name)
        if name=='listItems':text(x+w/2,y+h-15,'listItems  •  histórico')
        elif name=='listSearchResult':text(x+w/2,y+h/2,'listSearchResult  •  resultados')
        elif name=='panelEditor':
            text(x+w/2,y+h/2-10,'panelEditor',23)
            text(x+w/2,y+h/2+18,'14 controles de página   /   RIDs 117–130')
        else:text(x+w/2,y+h/2+4,label,10 if w<30 else 13,'white' if dark else '#143652')
    text(46,705,'Números em verde indicam o RID do clique. As listas ocupam a mesma origem e alternam a ordem visual.',14,align='start')
    text(46,731,'142 fechar    147 minimizar    132 carregar    131 salvar    168 opções    169 tela atual    171 anterior    170 próximo',14,align='start')
    E.ElementTree(svg).write(dest/'janela.svg',encoding='utf-8',xml_declaration=True)


def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,head,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(head.split())
            w.writerows(data)
    m,c=load()
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,sorted(m))
    design=[n for n in m if m[n]['nome'].endswith('::InitializeComponent')]
    types={m[n]['titular'] for n in design}
    core={n for n in m if m[n]['titular'] in types}
    scope=sorted(core|{499,*range(579,586),611,1098,*range(1089,1093),*range(175,183),*range(72,76)})
    def owner(n):return m[n]['nome'].split('::')[0]
    def short(s):return s.split('::')[-1]
    def src(t):return short(t[3]) if t[1]=='ldfld' else 'this' if t[1]=='ldarg.0' else t[1]
    fields={x['token']:x for x in rows('inventario/campos') if x['titular'] in types}
    tab('campos','token titular nome tipo acesso',([a,x['titular'],x['nome'],x['tipo_ou_base'],x['acesso']] for a,x in fields.items()))
    ev=[]; props=defaultdict(dict); parents={}; bindings=[]; actions=[]; resources=[]; inst={}; modal=[]; links=[]
    for n in scope:
        for j,t in enumerate(c[n]):
            i,o,a,s=t
            k=short(s)
            code=c[n]
            prev=code[j-1]
            if n in core and k.startswith('add_'):
                assert [x[1] for x in code[j-3:j]]==['ldarg.0','ldftn','newobj']
                h=rid(code[j-2][2])
                ev.append([n,owner(n),'ScanFunctions' if n==132 else src(code[j-4]),k[4:],code[j-2][0],prev[0],i,h,short(m[h]['nome']),len(c[h]),'ret' if c[h][0][1]=='ret' else 'corpo'])
            if n in design:
                if o=='stfld':
                    assert prev[1]=='newobj'
                    inst[n,k]=(a,i,prev[3].split('::')[0])
                if k in ('set_Name','set_Text','set_HeaderText','set_DataPropertyName') and prev[1]=='ldstr':
                    props[n,src(code[j-2])][k[4:]]=prev[3][1:-1]
                if k in ('set_Size','set_Location','set_ClientSize'):
                    u=props[n,src(code[j-4])]
                    keys=('x','y') if k=='set_Location' else ('largura','altura')
                    for key,ins in zip(keys,code[j-3:j-1]):u[key]=numero(ins)
                if k in ('set_AutoSize','set_AutoSizeMode','set_Visible','set_Enabled','set_ReadOnly','set_TabIndex','set_Clickable','set_Dock','set_FormBorderStyle','set_StartPosition','set_ControlBox','set_MaximizeBox','set_MinimizeBox') and prev[1].startswith('ldc.i4'):
                    props[n,src(code[j-2])][k[4:]]=numero(prev)
                if k in ('set_AcceptButton','set_CancelButton'):props[n,'this'][k[4:]]=src(prev)
                if s.endswith('Control+ControlCollection::Add'):
                    assert code[j-3][3].endswith('::get_Controls')
                    parents[n,src(prev)]=(src(code[j-4]),i,'Controls')
                if k=='AddRange':
                    l=max(v for v in range(j) if code[v][1]=='newarr')
                    children=[src(z) for z in code[l:j] if z[1]=='ldfld']
                    assert len(children)==numero(code[l-1])
                    for child in children:parents[n,child]=(src(code[l-3]),i,short(code[l-2][3])[4:])
            if s.endswith('ControlBindingsCollection::Add'):
                l=max(v for v in range(j) if code[v][3].endswith('::get_DataBindings'))
                args=code[l+1:j]
                strs=[z[3][1:-1] for z in args if z[1]=='ldstr']
                assert len(strs)==2
                bindings.append([n,i,owner(n),src(code[l-1]),strs[0],'.'.join(src(z) for z in args if z[1]=='ldfld'),strs[1],a,numero(prev) if a=='0x0A0001C5' else ''])
            if k=='ShowDialog':
                modal.append([n,m[n]['nome'],i,' '.join(z[0] for z in code if z[3].endswith('::Dispose'))])
            if o in ('call','callvirt','newobj') and a.startswith('0x06') and rid(a) in scope:
                links.append([n,i,o,rid(a),s])
            if o=='ldstr' and any(p in s.lower() for p in ('.png','.jpg','.gif','http:','https:','.icon','.backgroundimage','.imagestream','.image\'')):
                resources.append([n,i,m[n]['nome'],s[1:-1]])
            if k in ('Dispose','Clear','ShowDialog','Run','ShowBalloonTip','Close','Activate','BringToFront','SendToBack','Hide','set_Visible','set_Enabled','set_WindowState','set_DialogResult','set_SelectedNode','set_SelectedIndex','set_Location','Collect','Invoke','get_InvokeRequired','RunWorkerAsync','Start','set_DataSource','WriteValue','ValidateChildren','set_CheckForIllegalCrossThreadCalls','set_DialogResult','FromFile','Show','set_BackgroundImage','set_Icon','set_Image','get_Controls','load','save','unLoad','loadLang','fillTreeView') and n not in design:
                actions.append([n,i,m[n]['nome'],o,a,s])
    tab('eventos','rid titular emissor evento IL_funcao IL_delegado IL_inscricao handler nome instrucoes efeito',ev)
    tab('bindings','rid IL titular controle propriedade origem membro sobrecarga modo_explicito',bindings)
    tab('acoes','rid IL metodo opcode token destino',actions)
    tab('recursos','rid IL metodo literal',resources)
    tab('dialogos','rid metodo IL_modal IL_dispose',modal)
    tab('chamadas','rid IL opcode destino nome',links)
    labels='Name Text x y largura altura TabIndex Visible Enabled ReadOnly Clickable Dock HeaderText DataPropertyName FormBorderStyle StartPosition ControlBox MaximizeBox MinimizeBox AcceptButton CancelButton AutoSize AutoSizeMode'
    controls=[]
    for n in design:
        for name in ['this']+[k for r,k in inst if r==n]:
            p=props[n,name]
            controls.append([n,owner(n),name,*inst.get((n,name),('','',owner(n))),*parents.get((n,name),('','','')),*[p.get(x,'') for x in labels.split()],' '.join(x[3] for x in ev if x[0]==n and x[2]==name)])
    tab('controles','rid titular campo token IL_criacao tipo pai IL_adicao colecao '+labels+' eventos',controls)
    tab('metodos','rid token nome instrucoes arquivo grupo',([n,token(n),m[n]['nome'],len(c[n]),m[n]['arquivo'],'interface' if n in core else 'integração'] for n in scope))
    tab('componentes','tipo inicializador metodos instrucoes campos criados filhos eventos handlers',([owner(n),n,len(owned),sum(len(c[v]) for v in owned),sum(x['titular']==m[n]['titular'] for x in fields.values()),sum(r==n for r,k in inst),sum(r==n for r,k in parents),len(es),len({x[7] for x in es})] for n in design for owned in [[v for v in core if owner(v)==owner(n)]] for es in [[x for x in ev if x[0] in owned]]))
    pages=[]
    for x in rows('pesquisa/paginas'):
        n=int(x['auxiliar'])
        ctor=next(rid(a) for i,o,a,s in c[n] if o=='newobj')
        assert owner(ctor)==x['controle']==owner(int(x['load']))
        def at(key):return ' '.join(i for i,o,a,s in c[n] if short(s)==key)
        save=next((v for v in core if m[v]['nome']==owner(ctor)+'::save'),5)
        pages.append([x[t] for t in ('grupo','chave','IL110','caso','IL116','currentPage','modo','chamada','auxiliar','controle')]+[ctor,at('Dispose'),at('Clear'),at('Add'),at('load'),x['load'],save,at('Collect')])
    tab('paginas','grupo chave IL110 caso IL116 currentPage modo chamada auxiliar controle construtor descarte limpeza adicionar carregar load save coleta',pages)
    special={32,60,61,76,77,78,79,80,81,82,83,85,86,87,88,89,95,108,109,111,112,131,*range(132,175),482,483,484,494,495,496,497,499,579,580,581,582,583,611,1089,1090,1091,1092,1098,1142,1143}
    tab('ciclo','rid IL opcode operando simbolo',([n,*t] for n in sorted(special) for t in c[n]))
    tab('excecoes','rid ordem tipo inicio limite handler fim token excecao',([rid(x['metodo']),*list(x.values())[1:]] for x in rows('cil/excecoes') if rid(x['metodo']) in scope))
    tab('historico','rid IL opcode operando simbolo',([n,i,o,a,s] for n in sorted(core) for i,o,a,s in c[n] if short(s) in ('listItems','listSearchResult','currentPage','fillTreeView','get_NextNode','get_PrevNode','mantainCurrentScreen','get_SelectedNode','set_SelectedNode','getListSearchResultItemMemoryIndex','getListSearchResultItemType')))
    tab('handlers','rid metodo inscricoes apenas_ret emissores',([h,m[h]['nome'],len(group),int(len(c[h])==1),' '.join(str(x[0])+'/'+x[6] for x in group)] for h in sorted({x[7] for x in ev}) for group in [[x for x in ev if x[7]==h]]))
    mapa(dest)
    print(len(core),len(scope),sum(len(c[n]) for n in scope),len(inst),len(parents),len(ev),len({x[7] for x in ev}),len(bindings))
if __name__=='__main__':gerar(original=sys.argv[1:3] or None)
