"""Fase 07. Países, GUI e RTTI."""
from playerinfo import idiomas
from identidade import offsets,selecao,nativo,versoes,Path,rows,numero,check_image,load,read,rid,token
import re,struct,csv,argparse

out=Path("nation")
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
    for n in ("NATION","CONTINENT","NATIONAL_TEAM","TEAM","TEAM_CONTAINER"):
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
    types={x['TypeDef']:x['nome'] for x in rows('inventario/tipos') if x['nome'] in ("Nation","Nations","NationInformation","nationsInformation")}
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
    extra={4,5,7,91,94,95,97,100,107,116,120,131,240,263,264,399,422,423,*range(482,499),585,590,594,*range(597,608),*range(731,735),747,749,754,755,756,787,967,973,974,975,977,978,980,982,984,*range(987,1006),1020,1022,1024,1025,1052,1053,1055,1056,1058,1059,*range(1061,1079),1085,*range(1135,1147),*range(1170,1174),1232,1233,1411,1413}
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
    pt,en=idiomas(original[0]) if original else ({},{})
    if original:
        labels=[]
        counts={}
        for n in (1157,1159,1160):
            for j,(i,o,a,s) in enumerate(c[n]):
                key=s.strip("'")
                if o!='ldstr' or key not in pt and key not in en:continue
                ctrl=''
                value=''
                if n==1159:
                    ctrl=c[n][j-2][3].split('::')[-1]
                    value=counts[ctrl]=counts.get(ctrl,0)+1
                labels.append([n,i,ctrl,value,key,pt.get(key,''),en.get(key,'')])
        tab('idiomas','rid IL controle valor chave PT EN',labels)
    binds=[]
    for j,(i,o,a,s) in enumerate(c[1161]):
        if s.endswith('::get_DataBindings') and c[1161][j+1][1]=='ldstr':
            binds.append([i,c[1161][j-1][3].split('::')[-1],next(t[3].strip("'") for t in c[1161][j+2:] if t[1]=='ldstr')])
    tab('vinculos','IL1161 controle propriedade',binds)
    profiles=[]
    ops=[]
    shared={607,995,997,999,1000,1001,1002,1003,1004,1005,977,978,980,975,787,1075,1076,1078}
    addresses={506:['HN+4','HN+8'],507:['LN+4i','N+20'],508:['LN+4i'],510:['N+20'],511:['LN+4i'],512:['X','D(X)+8','D(D(X)+8)'],519:['T+108','N+108','N+104','D(N+104)+4j'],610:['hitN+4','D(hitN+4)']}
    national={(747,'IL_0206'):'P híbrido+80',(747,'IL_0250'):'P comum+316',(749,'IL_012E'):'P comum ou híbrido+316',(1232,'IL_029A'):'Q+80',(1233,'IL_0093'):'Q+80',(1053,'IL_00FA'):'C+220'}
    calls={token(t):t for t in [594,*range(597,606)]}
    for k,v in enumerate(versoes):
        init=selecao(c,996,k)
        assert any(t[2]==token(504) for t in c[init])
        off={s:numero(c[504][j-1]) for j,(i,o,a,s) in enumerate(c[504]) if o=='stsfld'}
        start=next(a for i,o,a,s in c[505] if o=='switch')[1:-1].split(', ')[k]
        j=next(j for j,x in enumerate(c[505]) if x[0]==start)
        profile=list(rows('club/perfis'))[k]
        marker=next(numero(c[init][j-1]) for j,t in enumerate(c[init]) if t[3].endswith('::OffsetNation'))
        assert hex(marker)==profile['NATIONAL_TEAM']
        profiles.append([v,init,profile['busca'],profile['cabecalho'],hex(marker),start,hex(numero(c[505][j+3])),hex(numero(c[505][j+1]))])
        for n in sorted(core|{610,747,749,1232,1233,1053}):
            idx=0
            for h,(i,o,a,s) in enumerate(c[n]):
                if a not in calls:continue
                r=calls[a]
                field=''
                if n in (540,541):
                    field=next(t[3] for t in reversed(c[n][:h]) if t[3] in off)
                    addr='N+'+str(off[field])
                elif n in addresses:
                    addr=addresses[n][idx]
                    idx+=1
                elif (n,i) in national:addr=national[n,i]
                else:
                    assert n not in core
                    continue
                ops.append([v,n,i,'W' if r>=602 else 'R',addr,field,r,{594:'texto',597:1,598:2,599:4,603:4,604:2,605:1}[r],c[n][h+1][1]])
        for x in rows('club/operacoes'):
            if int(x['build'])==v and int(x['rid']) in shared:
                ops.append(list(x.values()))
    tab('perfis','build init buscaTeams cabTeams NATIONAL_TEAM IL505 buscaNations cabNations',profiles)
    tab('operacoes','build rid IL modo endereco campo funcao bytes seguinte',ops)
    print(len(core),sum(len(c[n]) for n in core),len(scope),list(map(len,il)),len(ops))
    secondary=[]
    for x in rows('club/operacoes'):
        n=int(x['rid'])
        if n not in (1022,1024,1053,1056,1059):continue
        addr=x['endereco'].replace('C+', 'N+')
        secondary.append([x['build'],n,x['IL'],addr,x['bytes'],x['campo'],'condicional' if n in (1024,1059) else 'carga Club'])
    tab('elenco','build rid IL expressao bytes simbolo caminho',secondary)
    functions=[]
    for v in versoes:
        for delta,field,ui,readIL,writeIL in [
            (20,'NationID','sem controle numérico','0045',''),
            (40,'NationName','txtNationID','007B',''),
            (244,'NationDevelopment','cmbNationDevel','000F','0012'),
            (245,'NationEUMember','cmbNationEU','0033','0042'),
            (246,'NationImportance','cmbNationImportance','0057','005A'),
            (247,'NationLeagueStandard','txtNationLeagueStd','0069','0072'),
            (249,'NationEconomicFactor','txtNationEcFactor','0021','002A'),
            (268,'NationRep','txtNationRep','008D','008A')]:
            functions.append([v,field,'N+'+str(delta),ui,'540/IL_'+readIL,'541/IL_'+writeIL if writeIL else ''])
    tab('funcional','build propriedade origem controle leitura gravação',functions)
    if fm:prova(Path(fm).read_bytes(),tab)

def prova(b,tab):
    def data(v,l):return b[v-4194304:v-4194304+l]
    def d(v):return int.from_bytes(data(v,4),'little')
    proof=[]
    def add(v,l,name):proof.append([hex(v),data(v,l).hex(),name])
    for vt,slot,func in [(0x15aa73c,5,0xca4ca0),(0x15aa73c,14,0xca68c0),(0x15aa73c,13,0xca8e20),(0x15aa73c,15,0xca9d50),(0x15ca6ec,7,0xcf6ec0),*[(v,4,0x1096c90) for v in (0x15aa73c,0x15ca554,0x15ca6ec)]]:
        assert d(vt+slot*4)==func
        add(vt+slot*4,4,f'tabela {vt:X} índice {slot} aponta a {func:X}')
    for va,seq,note in [
        (0x1096c90,'8b4114c3','ID DWORD em +20'),
        (0xcad0e1,'e8da7cfcff','NATION chama TEAM_CONTAINER'),
        (0xcf4bce,'e84df0faff','NATIONAL_TEAM chama TEAM'),
        (0xca4ca0,'8b81c8000000','retorna N+200 desreferenciado'),
        (0xca68ca,'8d86c8000000508bcfe888a2f7ff','endereço N+200 para C20B60'),
        (0xc20ba9,'8b49188b49043b4108','coleção +24, vetor +4, tamanho +8'),
        (0xc20bb4,'8b1150ff522c8906','resolve e substitui a referência'),
        (0xcf6ee1,'b9d0ecb10133f6e843acf2ff','CONTINENT consulta C21B30'),
        (0xcf6ef5,'b9d0ecb101e8d1a7f2ff','CONTINENT enumera por C216D0'),
        (0xc21b30,'8b41188b48048b4108c3','tamanho da coleção +24'),
        (0xc216d7,'8b4918','entrada da coleção +24'),
        (0xca5f02,'80bef500000002','compara UE com 2'),
        (0xca7df8,'660fbebef7000000','padrão da liga com sinal'),
        (0xca7e14,'660fbe96f6000000','importância com sinal')]:
        assert data(va,len(seq)//2).hex()==seq,hex(va)
        add(va,len(seq)//2,note)
    for delta,v,w in [(268,0xca9837,0xcaa5d3),*[(244+i,0xca9863+i*22,0xcaa604+i*24) for i in range(6)]]:
        assert d(v+2)==d(w+2+(delta==268))==delta
        assert data(w,1)==(b'\x66' if delta==268 else b'\x8a')
        add(v,14,f'endereço N+{delta}')
        add(w,15 if delta==268 else 14,f'leitura N+{delta}')
    labels=[]
    for x in re.finditer(rb'\x83\xf8(.)\x75.\x6a\x00\x68(....)',data(0xc7ed9d,126),re.S):
        p=int.from_bytes(x[2],'little')
        labels.append([x[1][0],hex(0xc7ed9d+x.start()),hex(p),data(p,80).split(b'\0')[0].decode()])
    assert len(labels)==6
    tab('categorias','codigo VA texto_VA modelo',labels)
    tab('nativo','VA bytes significado',proof)
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    p.add_argument('--fm',required=True)
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
