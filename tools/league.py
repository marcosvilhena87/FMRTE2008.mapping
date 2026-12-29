"""Fase 08. Competições, GUI e RTTI."""
from playerinfo import idiomas
from identidade import offsets,selecao,nativo,versoes,Path,rows,numero,check_image,load,read,rid,token
import re,struct,csv,argparse

out=Path("league")
def hierarquia(path,tab):
    b=Path(path).read_bytes()
    def d(v):return struct.unpack_from('<I',b,v-0x400000)[0]
    def nome(t):
        i=t+8-0x400000
        return b[i:b.index(b'\0',i)].decode('ascii')[4:-2]
    vt=[]
    classes=[]
    import hashlib
    assert hashlib.sha256(b).hexdigest()=="157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d"
    for n in ("COMP","STAGE","LEAGUE_STAGE","GROUP_STAGE","CUP_STAGE","LEAGUE_TEAM_ARRAY","LEAGUE_SETTINGS","BRA_NAT_FIRST","BRA_NAT_SECOND","BRA_NAT_THIRD","BRA_CUP","EUR_CHAMPIONS_LEAGUE","LEAGUE_FATE_ACTION_PROMOTION","LEAGUE_FATE_ACTION_RELEGATION","LEAGUE_FATE_ACTION_TEAM_POINTS_DEDUCTED","?$DATABASE_TABLE@VCOMP@@","?$DEL_STEP_ARRAY@PAVCOMP@@J$0DC@"):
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
                    pos=m if p==-1 else ""
                    classes.append([n,j,stack[-1][1] if stack else "",nome(d(a)),m,p,w,pos,hex(a)])
                    stack.append((j+d(a+4),j))
    slots=[]
    for n,delta,t,*_ in vt:
        if delta!=0:continue
        if n in ("COMP","BRA_NAT_FIRST","BRA_NAT_SECOND","BRA_NAT_THIRD","BRA_CUP","EUR_CHAMPIONS_LEAGUE"):j,expected=4,0x1096c90
        elif n=="LEAGUE_STAGE":j,expected=44,0xdd0760
        else:continue
        assert d(int(t,16)+4*j)==expected
        slots.append([n,t,j,hex(expected)])
    assert len(slots)==7
    tab("slots","classe tabela indice VA",sorted(slots))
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
    types={x['TypeDef']:x['nome'] for x in rows('inventario/tipos') if x['nome'] in ("League","Leagues","Standing","leagueStandings")}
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
    extra={4,5,7,110,116,128,131,169,504,540,541,577,585,591,594,*range(597,606),608,967,974,980,*range(991,995),999,1000,1001,1004,1005,1028,1052,1053,1054,1092,1161,*range(1407,1414)}
    scope=sorted(core|{x[0] for x in refs}|extra)
    def part(n):
        return int(n>=700)
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,scope)
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[[],[]]
    routes=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il[part(n)].append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
            if a.startswith('0x06'):routes.append([n,i,o,rid(a),s])
    for j,l in enumerate(il):tab('cil'+str(j),'rid IL bloco opcode operando simbolo try sucessores_fim',l)
    tab('metodos','rid token nome instrucoes arquivo',([n,token(n),m[n]['nome'],len(c[n]),'cil'+str(part(n))+'.csv'] for n in scope))
    tab('chamadas','rid IL opcode destino simbolo',routes)
    labels={c[233][j-1][3]:s.strip("'") for j,(i,o,a,s) in enumerate(c[233]) if o=='ldstr'}
    grid={}
    for j,(i,o,a,s) in enumerate(c[231]):
        key=s.split('::')[-1]
        if key in ('set_DataPropertyName','set_ReadOnly','set_Visible'):
            ctrl=c[231][j-2][3]
            row=grid.setdefault(ctrl,dict(set_ReadOnly=0,set_Visible=1))
            if key=='set_DataPropertyName':row.update(prop=c[231][j-1][3].strip("'"),il=i)
            else:row[key]=numero(c[231][j-1])
    tab('grade','controle propriedade visivel somente_leitura IL231 chave',([ctrl.split('::')[-1],r['prop'],r['set_Visible'],r['set_ReadOnly'],r['il'],labels.get(ctrl,'')] for ctrl,r in grid.items()))
    if original:
        pt,en=idiomas(original[0])
        tab('idiomas','chave PT EN',([k,pt[k],en[k]] for k in labels.values()))
    addresses={608:'hit+4 H',292:'H+4 H+8',294:'LL+4i',295:'LL+4i L+20',296:'LL+4i',297:'LL+4i',299:'X D(X)+8 D(D(X)+8)',305:'L+60 L+20 L+208 A B+52 S-4',1001:'T+56',980:'Y D(Y)+8 D(D(Y)+8)',1053:'T+84',540:'N+247',541:'N+247'}
    limits={1053:'IL_0140',540:'IL_0069',541:'IL_0072'}
    widths={594:'Unicode',597:'Byte',598:'Int16',599:'Int32',603:'Int32',604:'Int16',605:'Byte'}
    props={0:'TeamPtr',4:'Position',21:'GamesPlayed',22:'Wins',23:'Draws',24:'Losts',26:'GoalsScored',28:'GoalsAllowed',30:'TotalPts'}
    ops=[]; profiles=[]; matrix=[]
    for k,v in enumerate(versoes):
        init=selecao(c,293,k)
        at=next(a for i,o,a,s in c[293] if o=='switch')[1:-1].split(', ')[k]
        j=next(j for j,t in enumerate(c[293]) if t[0]==at)
        profiles.append([v,at,init,numero(c[293][j+3]),numero(c[293][j+1])])
        off={s:numero(c[init][j-1]) for j,(i,o,a,s) in enumerate(c[init]) if o=='stsfld'}
        trace={}
        for n in sorted(core|set(addresses)):
            seq=addresses.get(n,'').split()
            for j,(i,o,a,s) in enumerate(c[n]):
                if n in limits and limits[n]!=i:continue
                if o!='call' or a not in {token(x) for x in widths}:continue
                f=rid(a)
                mode='R' if f<603 else 'W'
                if n in (326,327):
                    delta=off[next(t[3] for t in reversed(c[n][:j]) if t[1]=='ldsfld')]
                    addr='R+'+str(delta)
                    trace[delta,mode]=str(n)+'/'+i
                else:addr=seq.pop(0)
                ops.append([v,'interface externa' if n>=980 or n in limits else 'competição',n,i,mode,addr,widths[f],f,c[n][j+1][1]])
            assert not seq
        for delta,p in props.items():
            matrix.append([v,p,delta,trace[delta,'R'],trace.get((delta,'W'),''),next((x.split('::')[-1] for x,r in grid.items() if r['prop']==p and r['set_Visible']),''),('Byte + 1 mod 256' if delta==4 else 'direto')])
        matrix.append([v,'TeamName','0','310/IL_0006 → 1001 → 974 → 980','','colTeamName','derivado'])
    tab('perfis','build IL293 inicializador busca marcador',profiles)
    tab('operacoes','build dominio rid IL modo endereco tipo funcao seguinte',ops)
    tab('funcional','build propriedade delta leitura escrita coluna conversao',matrix)
    if fm:
        b=Path(fm).read_bytes()
        proof=[]
        def add(v,l,note):
            proof.append([hex(v),b[v-0x400000:v-0x400000+l].hex(),note])
        for v,l,note in [(0x1096C90,4,'ID'),(0xdd0760,19,'acesso indexado'),(0xdd08fa,29,'destruição'),(0xdc4120,18,'posição'),(0xdc4144,29,'reset'),(0xdc4ab3,42,'jogos e gols'),(0xdc4b33,24,'adversário'),(0xdc4b93,32,'pontos'),(0xdbbf99,8,'regras'),(0xdc4c81,14,'empate e vitória'),(0xdc4d3a,6,'derrota'),(0xdc9fe3,5,'comparador'),(0xdc5cc0,144,'ordenação'),(0xdc5ad6,20,'ordenação alternativa'),(0xdc2d60,210,'comparador alternativo'),(0xdc2200,200,'critérios')]:
            add(v,l,note)
        for k in range(11):add(0xdc22c8+4*k,4,'critério '+str(k))
        tab('nativo','VA bytes significado',proof)
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    p.add_argument('--fm',required=True)
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
