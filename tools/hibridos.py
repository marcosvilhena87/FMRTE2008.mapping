"""Fase 04.11. Integração das evidências por base e caminho híbrido."""
from identidade import offsets,selecao,nativo,versoes,Path,rows,numero,check_image,load,read,rid,token
import re,struct,csv,argparse

out=Path('player/hibridos')
def hierarquia(path,tab):
    # Confere a imagem específica e as três vbtables da fase de identidade.
    vb={x[1]:int(x[7],16) for x in nativo(path) if x[7]}
    b=Path(path).read_bytes()
    def d(v):return struct.unpack_from('<I',b,v-0x400000)[0]
    def nome(t):
        i=t+8-0x400000
        return b[i:b.index(b'\0',i)].decode('ascii')[4:-2]
    vt=[]
    classes=[]
    for n in ['ACTUAL_PLAYER_AND_NON_PLAYER','ACTUAL_PLAYER','ACTUAL_NON_PLAYER','PERSON']:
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
    scope=sorted({4,5,7,19,20,92,93,94,95,104,106,110,116,117,118,*range(121,127),129,131,
        205,206,263,264,279,281,356,357,365,366,367,368,394,395,416,417,418,422,423,424,425,
        484,485,486,489,490,495,553,557,585,594,595,*range(597,606),653,672,673,
        *range(714,751),754,755,756,758,759,*range(761,764),*range(770,788),843,844,845,957,958,959,
        960,1078,1081,1083,1084,1085,1124,1133,1134,1144,1145,1146,1152,1154,1155,
        *range(1170,1190),*range(1194,1333),1405,1407,1409,1410,1411,1412,1413})
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,scope)
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[[],[]]
    routes=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il[int(n>=1000)].append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
            if a.startswith('0x06'):routes.append([n,i,o,rid(a),s])
    for j,l in enumerate(il):tab('cil'+str(j),'rid IL bloco opcode operando simbolo try sucessores_fim',l)
    tab('metodos','rid token nome instrucoes arquivo',([n,token(n),m[n]['nome'],len(c[n]),'cil'+str(int(n>=1000))+'.csv'] for n in scope))
    tab('chamadas','rid IL opcode destino simbolo',routes)
    audit=[]
    profiles=[]
    compare=[]
    def source(group,ver):
        return [x for x in rows('player/'+group+'/auditoria') if int(x['build'])==ver]
    widths={597:1,598:2,599:4,601:8,602:8,603:4,604:2,605:1}
    for k,ver in enumerate(versoes):
        p=offsets(c,k)
        def val(code):return p[f'0x0400{code:04X}'][0]
        profiles.append([ver,selecao(c,758,k),selecao(c,1175,k),val(0x560),val(0x308),val(0x309),val(0x362),val(0x363)])
        def op(group,field,base,d,n,at):
            n=int(n)
            i=at if at.startswith('IL_') else 'IL_'+at
            x=next(x for x in c[n] if x[0]==i)
            f=rid(x[2])
            assert x[1]=='call' and f in widths and n in scope
            audit.append([ver,group,field,'W' if f>=602 else 'R',base,int(d),widths[f],n,i,f])
        for x in source('identidade',ver):
            if 'híbrido' in x['rota']:op(x['rota'].split()[0],x['campo'],'P',x['delta_P'],x['rid'],x['IL'])
        inf=source('info',ver)
        ref={x['propriedade']:int(x['inicio']) for x in inf if x['perfil']=='jogador'}
        for x in inf:
            if x['perfil']!='híbrido':continue
            field=x['propriedade']
            d=int(x['inicio'])
            compare.append([ver,field,ref[field],d,ref[field]-d,x['bytes']])
            for n in (715,716):op('PlayerInfo',field,'P',d,n,x['IL'+str(n)])
        for name,nums in [('atributos',(958,959)),('posicoes',(844,845))]:
            for x in source(name,ver):
                if x['tipo']!='híbrido':continue
                assert int(x['deslocamento_P'])==val(0x308)
                for n,key in zip(nums,('leitura','gravacao')):
                    op(name,x['propriedade'],'A',x.get(key,x.get('deslocamento_base')),n,x['IL'+str(n)])
        for x in source('personalidade',ver):
            if x['pessoa']=='jogador-técnico':
                for n in (672,673):op('Personalidade '+x['classe'],x['propriedade'],'S',x['deslocamento_B'],n,x['IL'+str(n)])
        for x in source('contrato',ver):
            if x['rota'].startswith('híbrido'):op('Contrato '+('Coach' if 'Coach' in x['rota'] else 'Player'),x['campo'],'C',x['delta_C'],x['rid'],x['IL_chamada'])
        for group,route in [('lesoes','jogador-técnico'),('relacoes','híbrido via Player')]:
            for x in source(group,ver):
                if x['rota']!=route:continue
                base,d=(x.get('endereço') or x.get('endereco')).split('+')
                op(group,x.get('campo') or base+'+'+d,base,d,x['rid'],x['IL'])
        for via in ['Player','Coach']:
            op('Personalidade '+via,'raiz','P',204,1178,'0009')
            op('Contrato '+via,'raiz','P',160,1181,'000A')
            op('Contrato '+via,'contrato','R',0,1181,'0015')
        op('atributos','raiz','P',val(0x308),784,'0009')
        op('posicoes','raiz','P',val(0x308),784,'0009')
        op('CoachAttributes','raiz','P',-16,1232,'002C')
        for n in (1232,1233,1315,1316):
            l=c[n]
            for j,(i,o,a,s) in enumerate(l):
                if o!='ldsfld':continue
                if n==1232 and not ('IL_003D'<=i<'IL_0095' or i>='IL_02A6'):continue
                if n==1233 and not 'IL_009F'<=i<'IL_0129':continue
                write=n in (1233,1316)
                idx=j+(4 if write else 2)
                field=l[idx+(-1 if write else 1)][3].split('::')[-1]
                op('CoachAttributes' if n>=1315 else 'Coach',field,'T' if n>=1315 else 'P',p[a][0],n,l[idx][0])
    tab('perfis','build init_player init_person marcador_hibrido delta_A_hibrido delta_A_comum ban lesao',profiles)
    tab('comparacao','build campo comum hibrido diferenca bytes',compare)
    tab('auditoria','build grupo campo sentido base delta bytes rid IL auxiliar',audit)
    pares=[]
    for ver in versoes:
        sub=[x for x in audit if x[0]==ver and x[2]!='raiz']
        for grupo,field in sorted(set((x[1],x[2]) for x in sub)):
            dados=[x for x in sub if x[1:3]==[grupo,field]]
            if grupo=='lesoes' and len(dados)!=2:continue
            leitura=[x for x in dados if x[3]=='R']
            escrita=[x for x in dados if x[3]=='W']
            if not leitura or len(leitura)>1:continue
            a=leitura[0]
            b=escrita[0] if escrita else None
            pares.append([ver,grupo,field,a[4],a[5],b[5] if b else '',a[6],b[5]-a[5] if b else '',a[7],a[8],b[7] if b else '',b[8] if b else ''])
    tab('pares','build grupo campo base leitura escrita bytes diferenca rid_R IL_R rid_W IL_W',pares)
    controles=[]
    for i,o,a,s in c[205]:
        if '::txtStaff' in s:ctrl=s.split('::')[-1]
        if o=='ldstr' and s.startswith("'Coach"):
            name=s.strip("'")
            x=next(r for r in pares if r[1]=='CoachAttributes' and r[2].lower()==name.lower())
            controles.append([i,ctrl,name,x[2],x[4],x[9],x[11]])
    tab('controles','IL205 controle propriedade campo delta_T IL1315 IL1316',controles)
    print(len(scope),list(map(len,il)),len(audit),len(routes))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2)
    p.add_argument('--fm')
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
