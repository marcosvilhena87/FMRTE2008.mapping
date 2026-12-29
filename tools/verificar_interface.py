"""Fase 10. Verifica o desenho e interpreta CIL sobre controles simulados."""
from interface import gerar,Path,sys,load,rows,out,token,numero,Counter
from tempfile import TemporaryDirectory

def run(code,obj,mouse=None):
    stack=[]
    pop=stack.pop
    push=stack.append
    pos={t[0]:j for j,t in enumerate(code)}
    pc=0
    loc={}
    for _ in range(250):
        i,o,a,s=code[pc]
        pc+=1
        k=s.split('::')[-1]
        if o=='ldarg.0':push(obj)
        elif o=='ldarg.2':push(mouse)
        elif o.startswith('ldc.i4'):push(-1 if o=='ldc.i4.m1' else numero(code[pc-1]))
        elif o in ('ldfld','ldflda'):push(pop()[k])
        elif o=='stfld':
            value=pop()
            pop()[k]=value
        elif o.startswith('stloc.'):loc[o[-1]]=pop()
        elif o=='ldloca.s':push(loc[a])
        elif o=='castclass':pass
        elif o in ('add','sub','ceq'):
            y,x=pop(),pop()
            push({'add':lambda:x+y,'sub':lambda:x-y,'ceq':lambda:x==y}[o]())
        elif o in ('brfalse.s','brtrue.s'):
            if bool(pop())==(o=='brtrue.s'):pc=pos[a]
        elif o in ('bne.un','ble.s','beq.s'):
            y,x=pop(),pop()
            if {'bne.un':x!=y,'ble.s':x<=y,'beq.s':x==y}[o]:pc=pos[a]
        elif o=='newobj' and s=='System.Drawing.Point::.ctor':
            y,x=pop(),pop()
            push(dict(X=x,Y=y))
        elif o in ('call','callvirt'):
            if k.startswith('get_'):push(pop()[k[4:]])
            elif k.startswith('set_'):
                val=pop()
                pop()[k[4:]]=val
            elif k=='fillTreeView':
                typ,index=pop(),pop()
                pop()['route']=(index,typ)
            elif k in ('Activate','BringToFront','Select','Close'):pop()['actions'].append(k)
            else:raise AssertionError((i,k))
        elif o=='ret':
            assert not stack
            return
        else:raise AssertionError((i,o))
    raise AssertionError('limite')

def verify(original=None):
    m,c=load()
    def table(name):return list(rows('interface/'+name))
    with TemporaryDirectory() as tmp:
        gerar(Path(tmp),original)
        assert (Path(tmp)/"janela.svg").read_bytes()==(out/"janela.svg").read_bytes()
        assert {p.name for p in Path(tmp).glob('*.csv')}=={p.name for p in out.glob('*.csv')}
        for p in Path(tmp).glob('*.csv'):assert p.read_bytes()==(out/p.name).read_bytes(),p
    controls={(x['rid'],x['campo']):x for x in table('controles')}
    assert len(controls)==695
    assert Counter(x['colecao'] for x in controls.values())=={'Controls':634,'Columns':29,'Items':2,'':30}
    for (r,k),x in controls.items():
        seen=set()
        while x['pai']:
            assert x['campo'] not in seen
            seen.add(x['campo'])
            x=controls[r,x['pai']]
        if seen:assert x['campo']=='this'
    ev=table('eventos')
    assert len(ev)==715 and len(table('handlers'))==192
    assert sum(x['efeito']=='ret' for x in ev)==18
    for x in ev:
        if x['rid'] not in ('95','132'):assert (x['rid'],x['emissor']) in controls
        assert next(t[2] for t in c[int(x['rid'])] if t[0]==x['IL_funcao'])==token(int(x['handler']))
    assert len(table('bindings'))==194
    pages=table('paginas')
    assert len(pages)==29 and len({x['chave'] for x in pages})==21
    assert {int(x['auxiliar']) for x in pages}==set(range(117,131))
    assert {x['auxiliar'] for x in pages if x['carregar']<x['adicionar']}=={'129'}
    assert {x['chave'] for x in pages if x['save']=='5'}=={'clubPlayers','cloneCenter'}
    assert len(table('dialogos'))==13
    for n in (6,78,87,97,100,139,580,582):
        assert not any(a==token(n) for code in c.values() for _,_,a,_ in code),n
    assert [a for _,_,a,_ in c[132] if a in (token(579),token(581))]==[token(581),token(579),token(581)]
    assert not any(s.endswith('::currentPage') and o=='ldfld' for code in c.values() for _,o,_,s in code)
    win=dict(Location=dict(X=100,Y=200),prevLeftClick=dict(X=0,Y=0),isFirst=False,toBlock=False,actions=[])
    def move(b,x,y):run(c[138],win,dict(Button=b,X=x,Y=y))
    left=1048576
    move(0,0,0)
    move(left,10,20)
    assert win['Location']==dict(X=100,Y=200)
    move(left,17,18)
    assert win['Location']==dict(X=107,Y=198)
    move(left,22,28)
    assert win['Location']==dict(X=107,Y=198) and win['prevLeftClick']==dict(X=22,Y=28)
    move(left,23,29)
    assert win['Location']==dict(X=108,Y=199)
    move(0,0,0)
    assert win['isFirst'] and win['toBlock']
    run(c[147],win)
    run(c[165],win)
    assert win['WindowState']==1 and win['actions']==['Activate','BringToFront']
    run(c[142],win)
    assert win['actions'][-1]=='Close'
    for r,key in [(170,'NextNode'),(171,'PrevNode')]:
        for count,selected,target in [(0,None,None),(1,None,None),(1,True,None),(1,True,'irmão')]:
            node={key:target} if selected else None
            tree=dict(Nodes=dict(Count=count),SelectedNode=node,actions=[])
            run(c[r],dict(treeView=tree))
            assert tree['SelectedNode']==(target or node)
            assert tree['actions']==(['Select'] if selected else [])
    for index in (-1,0,15):
        for flag in (True,False):
            form={}
            run(c[60],dict(Index=index,Clickable=flag,type='n',ParentForm=form))
            assert form.get('route')==((index,'n') if index!=-1 and flag else None)
    print('Fase 10 OK')
if __name__=='__main__':verify(sys.argv[1:3] or None)
