"""Fase 05. Comissão técnica, GUI e RTTI."""
from playerinfo import idiomas
from identidade import offsets,selecao,nativo,versoes,Path,rows,numero,check_image,load,read,rid,token
import re,struct,csv,argparse

out=Path('coach')
def hierarquia(path,tab):
    # Confere a imagem específica e as três vbtables da fase de identidade.
    vb={x[1]:int(x[7],16) for x in nativo(path) if x[7]}
    b=Path(path).read_bytes()
    def d(v):return struct.unpack_from('<I',b,v-0x400000)[0]
    assert b[0x8dc413:0x8dc416]==bytes.fromhex('c74604')
    vb['HUMAN_NON_PLAYER']=d(0xcdc416)
    assert [d(vb['HUMAN_NON_PLAYER']+i) for i in (0,4,8)]==[4294967292,664,700]
    def nome(t):
        i=t+8-0x400000
        return b[i:b.index(b'\0',i)].decode('ascii')[4:-2]
    vt=[]
    classes=[]
    for n in ['ACTUAL_PLAYER_AND_NON_PLAYER','HUMAN_NON_PLAYER','ACTUAL_NON_PLAYER','PERSON']:
        t=b.index(b'.?AV'+n.encode()+b'@@\0')+0x400000-8
        seen=set()
        for x in re.finditer(re.escape(struct.pack('<I',t)),b):
            col=x.start()+0x400000-12
            if d(col) or d(col+8) or not 0x121a000<=d(col+16)<0x187d000:continue
            for y in re.finditer(re.escape(struct.pack('<I',col)),b):
                v=y.start()+0x400004
                if not 0x121a000<=v<0x187d000 or not 0x401000<=d(v)<0x121a000:continue
                vt.append([n,d(col+4),hex(v),hex(col),hex(d(col+16)),hex(d(v))])
                if d(col+4)!=0 or n in seen:continue
                seen.add(n)
                h=d(col+16)
                stack=[]
                for j in range(d(h+8)):
                    a=d(d(h+12)+4*j)
                    while stack and stack[-1][0]<j:stack.pop()
                    m,p,w=struct.unpack_from('<iii',b,a+8-0x400000)
                    pos=m if p==-1 else m+p+d(vb[n]+w)
                    classes.append([n,j,stack[-1][1] if stack else '',nome(d(a)),m,p,w,pos,hex(a)])
                    stack.append((j+d(a+4),j))
    tab('tabelas','classe delta tabela localizador hierarquia primeira_funcao',sorted(vt))
    tab('heranca','classe indice pai base mdisp pdisp vdisp inicio descritor',classes)

def gerar(dest=out,original=None,fm=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    if fm:hierarquia(fm,tab)
    m,c=load()
    types={x['TypeDef']:x['nome'] for x in rows('inventario/tipos') if x['nome'] in ('Persons','Coach','CoachAttributes')}
    core={n for n in m if m[n]['titular'] in types}
    members=[]
    targets=set(types)
    for file in ('campos','metodos','propriedades'):
        for x in rows('inventario/'+file):
            if x['titular'] not in types:continue
            members.append([types[x['titular']],file,*[x[k] for k in ('token','nome','acesso','modificadores','assinatura','acessores')]])
            targets.add(x['token'])
    tab('inventario','tipo tabela token nome acesso modificadores assinatura acessores',members)
    refs=[[n,i,o,a,s] for n in m if n not in core for i,o,a,s in c[n] if a in targets]
    tab('referencias','rid IL opcode token simbolo',refs)
    scope=sorted(core|{x[0] for x in refs}|{4,5,7,110,116,117,118,122,126,129,131,169,*range(183,211),*range(237,287),
        *range(328,359),365,366,422,423,*range(482,499),*range(542,562),586,594,595,*range(597,606),609,627,648,
        *range(653,674),746,747,749,758,771,777,778,779,996,*range(1093,1098),*range(1147,1156),*range(1317,1333),1411,1413})
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,scope)
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[[],[],[]]
    routes=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il[int(n>=1000) if n not in (184,238) else 2].append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
            if a.startswith('0x06'):routes.append([n,i,o,rid(a),s])
    for j,l in enumerate(il):tab('cil'+str(j),'rid IL bloco opcode operando simbolo try sucessores_fim',l)
    tab('metodos','rid token nome instrucoes arquivo',([n,token(n),m[n]['nome'],len(c[n]),'cil'+str(int(n>=1000) if n not in (184,238) else 2)+'.csv'] for n in scope))
    tab('chamadas','rid IL opcode destino simbolo',routes)
    events=[]
    for n in [184,238]:
        for j,(i,o,a,s) in enumerate(c[n]):
            if o=='ldftn':
                ctrl=c[n][j-2][3].split('::')[-1] or 'this'
                events.append([n,i,ctrl,rid(a),s,*next((k,z.split('::')[-1]) for k,op,t,z in c[n][j:] if '::add_' in z)])
    tab('eventos','rid IL controle handler simbolo IL_add evento',events)
    binds=[]
    for n in (263,205):
        for j,(i,o,a,s) in enumerate(c[n]):
            if o=='ldstr' and s!="'Text'":
                ctrl=next(z.split('::')[-1] for k,op,t,z in reversed(c[n][:j]) if '::txt' in z)
                binds.append([n,i,ctrl,s.strip("'"),next((x[3] for x in events if x[2]==ctrl and x[-1]=='add_Validated'),'')])
    tab('vinculos','rid IL controle propriedade validador',binds)
    presets=[]
    for n in (195,*range(197,203)):
        vals=[numero(x) for x in c[n] if x[1].startswith('ldc.i4')]
        presets.append([n,m[n]['nome'].split('::')[-1].split('_')[0],*vals,*[i for i,o,a,s in c[n] if a in (token(193),token(196))]])
    tab('perfis','RID botao valor CA PA IL193 IL196',presets)
    if original:
        pt,en=idiomas(original[0])
        keys={'3015','3016','0014','0103','0018','0019'}|{x[1] for x in presets}
        keys.update(s.strip("'") for n in (184,238) for i,o,a,s in c[n] if o=='ldstr' and s.strip("'").startswith(('lbl','btn','l1')))
        tab('idiomas','chave PT EN',([k,pt.get(k,''),en.get(k,'')] for k in sorted(keys)))
    attr=[]
    for n,i,ctrl,prop,val in binds:
        if n!=205:continue
        getter=next(r for r in core if m[r]['nome'].endswith('::get_'+prop))
        fld=c[getter][1][2]
        assert c[getter+1][-2][2]==fld
        mult=any(o=='div' for _,o,_,_ in c[getter])
        assert mult==any(o=='mul' for _,o,_,_ in c[getter+1])
        assert val==(189 if mult else 210)
        j=next(j for j,x in enumerate(c[1315]) if x[2]==fld)
        k=next(j for j,x in enumerate(c[1316]) if x[2]==fld)
        off=c[1315][j-3][2]
        assert c[1316][k-3][2]==off
        attr.append([prop,ctrl,i,getter,getter+1,fld,off,int(mult),val,c[1315][j-1][0],c[1316][k+1][0]])
    tab('atributos','propriedade controle IL205 get set campo offset escala validador IL1315 IL1316',attr)
    access=[]
    constants=[]
    builds=[]
    for k,v in enumerate(versoes):
        p=offsets(c,k)
        init=selecao(c,1175,k)
        sig=next(numero(c[1175][j+1]) for j,x in enumerate(c[1175]) if x[2]==token(init))
        names={}
        for i,o,a,s in c[init]:
            if o!='stsfld':continue
            name=s.split('::')[-1]
            names[name]=p[a][0]
            constants.append([v,init,i,a,name,p[a][0],sum(t==a and op=='ldsfld' for l in c.values() for _,op,t,_ in l)])
        builds.append([v,init,sig,*[names['Offset'+u] for u in ('PersonsList','Staff','PlayerStaff','Gamer')]])
        def data(folder):return [x for x in rows('player/'+folder+'/auditoria') if int(x['build'])==v]
        for kind in range(3):
            def add(group,field,r,i,b,d,offset='',guard=''):
                l=c[int(r)]
                j=next(j for j,x in enumerate(l) if x[0]==i)
                aux=rid(l[j][2])
                mode='R' if aux<602 else 'W'
                size={597:1,598:2,599:4,601:8,602:8,603:4,604:2,605:1}[aux]
                if mode=='W':assert l[j+1][1]=='pop'
                access.append([v,kind,group,field,mode,b,int(d),size,r,i,aux,offset,guard])
            for n in (1232,1233):
                for j,(i,o,a,s) in enumerate(c[n]):
                    if o!='ldsfld':continue
                    if n==1232:
                        branch=1 if i<'IL_009A' else 0 if i<'IL_0136' else 2 if i<'IL_0214' else None
                    else:branch=None if i<'IL_0131' else 0 if i<'IL_01BC' else 2
                    if branch is not None and kind!=branch:continue
                    call=next(l for l,op,t,z in c[n][j:] if t in {token(r) for r in (597,598,599,603,604,605)})
                    add('Coach',s.split('::Offset')[-1],n,call,'P',p[a][0],a)
            if kind==1:add('raiz','T',1232,'IL_002C','P',-16)
            else:
                n=1179 if kind==0 else 1180
                a=c[n][1][2]
                add('raiz','T',n,'IL_0009','P',p[a][0],a)
            for prop,_,_,_,_,_,off,_,_,r,w in attr:
                add('CoachAttributes',prop,1315,r,'T',p[off][0],off)
                add('CoachAttributes',prop,1316,w,'T',p[off][0],off)
            for n,field,i in [(1178,'S','IL_0009'),(1181,'R','IL_000A')]:
                a=c[n][1][2]
                add('raiz',field,n,i,'P',p[a][0],a)
            add('raiz','C',1181,'IL_0015','R',0,'','R != 0')
            for x in data('personalidade'):
                if x['classe']=='Coach' and x['pessoa']==('técnico','jogador-técnico','humano')[kind]:
                    for n in (672,673):add('Personality',x['propriedade'],n,x['IL'+str(n)],'S',x['deslocamento_B'])
            for x in data('contrato'):
                if x['rota']==('técnico','híbrido via Coach','humano')[kind]:
                    add('Contract',x['campo'],x['rid'],x['IL_chamada'],'C',x['delta_C'],x['token_offset'],'contrato carregado')
            if kind!=2:
                for x in data('relacoes'):
                    if x['rota']==('técnico','híbrido via Player')[kind]:
                        addr=x['endereço']
                        add('Relations' if kind==0 else 'Relations via Player',x['campo'] or addr,x['rid'],x['IL'],addr[0],addr[2:],'','por registro' if addr[0]=='E' else '')
    tab('constantes','build RID IL token campo valor usos_ldsfld',constants)
    tab('builds','build init busca lista comum hibrido humano',builds)
    tab('auditoria','build tipo grupo campo sentido base delta bytes RID IL auxiliar offset condicao',access)
    # Projeção por local de chamada. Inclui resolvedores já presentes na auditoria.
    loc=[]
    for v in versoes:
        for n,expr in {609:['candidato+4','lista'],1174:['lista+4','lista+8'],1176:['V+4i','P'],
            1177:['V+4i','P'],1178:['P+204'],1179:['P-8'],1180:['P-624'],1181:['P+160','R'],
            1182:['V+4i','P+20'],1183:['V+4i'],1186:['V+4i','P+44'],1187:['P+44'],1188:['P+48'],
            1189:['P+52'],1190:['V+4i','P+48'],1191:['V+4i','P+52'],771:['N+36','D(N+36)+8']}.items():
            calls=[i for i,o,a,s in c[n] if a==token(599)]
            assert len(calls)==len(expr)
            loc.extend([v,n,i,599,addr] for i,addr in zip(calls,expr))
    tab('resolucao','build RID IL leitor endereco',loc)
    from collections import defaultdict
    pairs=defaultdict(dict)
    for v,t,g,f,mode,b,d,size,n,i,aux,field,guard in access:
        key=(v,t,g,f)
        assert mode not in pairs[key]
        pairs[key][mode]=(b,d,size,n,i)
    joined=[]
    for key,rw in pairs.items():
        b,d,size,n,i=rw['R']
        if 'W' in rw:
            assert rw['W'][:3]==(b,d,size)
        joined.append([*key,b,d,size,n,i,*rw.get('W',('','','','',''))[3:]])
    tab('pares','build tipo grupo campo base delta bytes RID_R IL_R RID_W IL_W',joined)
    levels=[]
    for n,button,raw,ca,pa,*_ in presets:
        for mult in (1,5):
            for t in range(3):
                levels.append([n,button,t,mult,raw,raw*mult,ca,pa,int(t!=1)])
    tab('efeito_perfis','RID botao tipo multiplicador byte_direto byte_escalado CA PA grava_CA_PA',levels)
    nodes=[]
    for i,o,a,s in c[110]:
        if 'IL_0320'<=i<'IL_0584' and o=='ldstr' and not s.strip("'").isnumeric():
            nodes.append([0 if i<'IL_03D1' else 2 if i<'IL_0457' else 1,i,s.strip("'")])
    tab('paginas','tipo IL110 no',nodes)
    print(len(core),sum(len(c[n]) for n in core),len(scope),list(map(len,il)),len(access),len(events))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    p.add_argument('--fm',required=True)
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
