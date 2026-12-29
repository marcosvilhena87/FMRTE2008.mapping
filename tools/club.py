"""Fase 06. Clubes, GUI e RTTI."""
from playerinfo import idiomas
from identidade import offsets,selecao,nativo,versoes,Path,rows,numero,check_image,load,read,rid,token
import re,struct,csv,argparse

out=Path('club')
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
    for n in ("CLUB","TEAM","NATIONAL_TEAM","CLUB_FINANCE","STADIUM"):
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
    types={x['TypeDef']:x['nome'] for x in rows('inventario/tipos') if x['nome'] in ('Club','Clubs','Teams','ClubFinances','Stadium','Affiliation','Affiliations','PlayersList','clubsPlayers','clubInformation','clubsAffiliations')}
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
    scope=sorted(core|{x[0] for x in refs}|{4,5,7,110,116,119,120,131,169,291,298,299,504,509,512,772,1099,1101,585,589,590,*range(594,608),744,747,749,787,*range(1093,1098),1411,1413})
    def part(n):
        return 2 if n in (212,563,1136) else int(n>=960)
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,scope)
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[[],[],[]]
    routes=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il[part(n)].append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
            if a.startswith('0x06'):routes.append([n,i,o,rid(a),s])
    for j,l in enumerate(il):tab('cil'+str(j),'rid IL bloco opcode operando simbolo try sucessores_fim',l)
    tab('metodos','rid token nome instrucoes arquivo',([n,token(n),m[n]['nome'],len(c[n]),'cil'+str(part(n))+'.csv'] for n in scope))
    tab('chamadas','rid IL opcode destino simbolo',routes)
    events=[]
    for n in [212,563,1136]:
        for j,(i,o,a,s) in enumerate(c[n]):
            if o=='ldftn':
                ctrl=c[n][j-2][3].split('::')[-1] or 'this'
                events.append([n,i,ctrl,rid(a),s,*next((k,z.split('::')[-1]) for k,op,t,z in c[n][j:] if '::add_' in z)])
    tab('eventos','rid IL controle handler simbolo IL_add evento',events)
    binds=[]
    for j,(i,o,a,s) in enumerate(c[577]):
        if s.endswith('::get_DataBindings') and c[577][j+1][1]=='ldstr':
            binds.append([i,c[577][j-1][3].split('::')[-1],c[577][j+1][3],next(t[3] for t in c[577][j+2:] if t[1]=='ldstr')])
    tab('vinculos','IL577 controle destino origem',binds)
    if original:
        pt,en=idiomas(original[0])
        labels=[]
        for n in (223,224,1138,576,1140):
            for j,(i,o,a,s) in enumerate(c[n]):
                key=s.strip("'")
                if o!='ldstr' or not key.isdigit():continue
                value=numero(c[n][j-1]) if n in (223,224) else dict(zip(map(str,range(8001,8008)),[10,9,18,11,3,13,'outros'])).get(key,'')
                labels.append([n,i,key,value,hex(1<<value) if n==223 else '',pt.get(key,''),en.get(key,'')])
        tab('rotulos','rid IL chave valor mascara PT EN',labels)
    access=[]
    profiles=[]
    layout=[]
    for k,v in enumerate(versoes):
        init=selecao(c,996,k)
        j=next(j for j,x in enumerate(c[996]) if x[2]==token(init))
        off={}
        for n in (967,init):
            for h,(i,o,a,s) in enumerate(c[n]):
                if o!='stsfld':continue
                prev=c[n][h-1]
                off[s]=int(prev[3].strip("'"),16) if prev[1]=='ldstr' else numero(prev)
                layout.append([v,n,i,s,off[s],hex(off[s])])
        profiles.append([v,init,c[996][j][0],*[hex(numero(c[996][j+t])) for t in (3,1)],*[hex(off['FMRTE.GameClasses.'+s]) for s in ('Teams::OffsetClub','Teams::OffsetNation','Clubs::financesTrueString')]])
        for n in sorted(core|{299,512,606,607,787,1099}):
            for j,(i,o,a,s) in enumerate(c[n]):
                if a not in {token(t) for t in (594,*range(597,606))}:continue
                r=rid(a)
                field=next((x[3] for x in reversed(c[n][max(0,j-5):j]) if x[3] in off),'')
                base='C'
                if n in (1023,1024):base='F'
                if n in (1059,1060):base='A'
                if n in (1075,1076):base='S'
                if n in (977,978,997,1000,1001,1002,1078) or field.split('::')[-1].startswith('OffsetTeam') and 'OffsetTeams' not in field:base='T'
                if n==1056:base='C+308'
                expr=''
                if n in (606,607):expr='hit+4' if i=='IL_0019' else 'D(hit+4)'
                elif n in (968,995):expr='H+4' if i=='IL_0009' else 'H+8'
                elif n==1099:
                    at=next(t[2] for t in c[n] if t[1]=="switch")[1:-1].split(", ")[k]
                    start=next(h for h,t in enumerate(c[n]) if t[0]==at)
                    if j-start not in (5,10):continue
                    expr=hex(int(c[n][start][3].strip("'"),16)+(2 if j-start==10 else 0))
                elif n in (980,299,512):expr={'IL_0001':'X','IL_000C':'D(X)+8','IL_0013':'D(D(X)+8)'}[i]
                elif n==787:expr='P'
                elif n in (1004,1005) and i=='IL_0012':expr='T'
                elif (n,i) in {(1053,'IL_01BD'),(1078,'IL_004E'),(1059,'IL_0002'),(1022,'IL_000E'),(1056,'IL_001C')}:
                    expr={1053:'D(C+104)+4i',1078:'D(T+180)+4i',1059:'D(C+308)+4i',1022:'F',1056:'C+308'}[n]
                elif not field:
                    assert n in (971,972,976,977,978,979,997,999,1002,1003,1004,1005),(n,i)
                    expr=('LC' if n in (971,972,976,979) else 'LT')+'+4i'
                if expr:field=''
                else:expr=base+'+'+str(off[field])
                access.append([v,n,i,'W' if r>=602 else 'R',expr,field,r,{594:'texto',597:1,598:2,599:4,603:4,604:2,605:1}[r],c[n][j+1][1]])
    tab('perfis','build inicializador IL996 busca cabecalho TEAM NATIONAL_TEAM CLUB_FINANCE',profiles)
    tab('offsets','build rid IL campo decimal hex',layout)
    tab('operacoes','build rid IL modo endereco campo funcao bytes seguinte',access)
    print(len(core),sum(len(c[n]) for n in core),len(scope),list(map(len,il)),len(access),len(events))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    p.add_argument('--fm',required=True)
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
