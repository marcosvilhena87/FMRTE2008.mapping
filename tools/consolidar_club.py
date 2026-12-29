"""06.1. Cruzamento de operações do editor com evidência de FM 52395."""
from club import Path,load,rows,versoes,numero,token,check_image,csv,struct,re,argparse
from hashlib import sha256
from collections import defaultdict,Counter
out=Path('club/consolidacao')

def native(path,tab):
    b=Path(path).read_bytes()
    assert sha256(b).hexdigest()=='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
    def buf(v,l):return b[v-4194304:v-4194304+l]
    def d(v):return int.from_bytes(buf(v,4),'little')
    def string(v):return buf(v,160).split(b'\0')[0].decode('ascii')
    evidence=[]
    def add(v,l,tag):
        evidence.append([hex(v),buf(v,l).hex(),tag])
    for va,seq,tag in [
        (0xca3c3f,'e82c3df8ff','TEAM chama TEAM_BASE'),
        (0xc6aa35,'e886a30000','CLUB chama TEAM_CONTAINER'),
        (0xc2798d,'e8fefe7eff','TEAM_BASE chama 417890'),
        (0xc74dde,'e8ad2a7aff','TEAM_CONTAINER chama 417890'),
        (0x417890,'8bc1','registro em EAX'),
        (0x4178c3,'83c9ff','ECX = -1'),
        (0x4178e8,'894814894818','dois DWORD em +20 e +24'),
        (0xc74e3e,'895e68885e6c','vetor C+104 e byte C+108'),
        (0xc6aacb,'899e34010000889e38010000','vetor C+308 e byte C+312'),
        (0xc6ac2b,'899e1c010000','C+284'),
        (0xca3cc0,'899eb400000066899eb8000000','vetor T+180 e inicialização conjunta de dois bytes em T+184'),
        (0xc7c660,'33c089413889413c','T+56 e T+60'),
        (0xc7d0d0,'8b413c85c0740883f802740333c0c3b801000000c3','predicado 0 ou 2'),
        (0xc7d0f0,'8b413c83f801740883f810740333c0c3b801000000c3','predicado 1 ou 16'),
        (0xc7d110,'8b413c83f80b741283f80c740d83f812740883f80a740333c0c3b801000000c3','predicado 11 12 18 10'),
        (0xc7d900,'8b413c83f803740d83f80c7e0583f8117e0332c0c3b001c3','predicado 3 ou 13 a 17'),
        (0xc6a68f,'e88c8e0500','construção de CLUB_FINANCE_BASE'),
        (0xcc3539,'894604','DWORD F+4'),
        (0xc6a7e4,'014140014144','mesmo incremento F+64 e F+68'),
        (0xcd3d94,'c706b4945901','tabela CLUB_FINANCE em ESI'),
        (0xc7d4b8,'0fbe4c240c8d54240c894e3c','extensão de sinal de byte para DWORD em +60'),
        (0xcd3e63,'c7464864000000','DWORD F+72 recebe 100'),
        (0xcc7b92,'8bf18b464885c0','F+72 lido como DWORD'),
        (0xcc7ba3,'83f8647d15','limiar 100'),
        (0xcc7bb0,'dc0d50384801','multiplicação pelo fator 0,01'),
        (0x1483850,struct.pack('<d',.01).hex(),'constante'),
        (0xf44d3b,'6a0457ff5008','argumento de tamanho 4')]:
        assert buf(va,len(seq)//2).hex()==seq,hex(va)
        add(va,len(seq)//2,tag)
    for slot,func in [(2,0xccb470),(17,0xcc7b90),(16,0xc6a7e0)]:
        v=0x15994b4+4*slot
        assert d(v)==func
        add(v,4,'CLUB_FINANCE slot %d aponta para %s'%(slot,hex(func)))
    for v,delta in [(0xccb479,68),(0xccb491,64),(0xccb664,192),(0xccb707,184),(0xccb88c,72)]:
        assert buf(v,1)==b'\x8d' and buf(v+2,1)[0]==delta
        j=v+buf(v,15).index(b'\xe8')
        assert j+5+d(j+1)==0xf44d30
        add(v,j+5-v,'endereço F+%d entregue a F44D30'%delta)
    add(0xc7cc00,28,'despacho do nome de equipe por código mais um')
    add(0xc7cd24,20,'índices do despacho')
    add(0xc7cd04,32,'destinos')
    add(0xc7eb5c,3,'código do formatador em EBP+44')
    add(0xc7ec85,3,'segunda leitura do código do formatador')
    labels={}
    for k in [0,9,10,11,12,18]:
        v=d(0xc7cd04+4*buf(0xc7cd25+k,1)[0])
        assert buf(v+25,1)==b'\x68'
        labels[k]=(hex(v+25),string(d(v+26)))
        add(v+25,5,'rótulo de grupo %d'%k)
    types={0:('','',labels[0][1])}
    for x in re.finditer(rb'\x83\xf8(.)\x75.(?:\x6a\x00)?\x68(....)',buf(0xc7eb5f,0x1da),re.S):
        v=0xc7eb5f+x.start()
        p=int.from_bytes(x[2],'little')
        types[x[1][0]]=(hex(v),hex(p),string(p).split('<COMMENT')[0].split('[COMMENT')[0])
        add(v,len(x[0]),'comparação e referência de texto %d'%x[1][0])
    assert set(types)==set(range(21)),types.keys()
    tab('nativo','VA bytes significado',evidence)
    tab('categorias','codigo comparacao texto_VA modelo grupo_VA grupo',([k,*types[k],*labels.get(k,('',''))] for k in sorted(types)))

def gerar(dest=out,fm=None,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(n,h,data):
        with (dest/(n+'.csv')).open('w',newline='',encoding='utf8') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(h.split())
            w.writerows(data)
    if fm:native(fm,tab)
    m,c=load()
    scope={int(x['rid']) for x in rows('club/metodos')}|{754,755,756}
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,sorted(scope))
    # Executa somente a decisão do tipo no RID 1138.
    ins={i:(o,a,j) for j,(i,o,a,s) in enumerate(c[1138])}
    def branch(k):
        i='IL_006A'
        st=[]
        while i not in ('IL_00A8','IL_00C9','IL_00FE','IL_0133','IL_0168','IL_019D','IL_01CF','IL_0201'):
            o,a,j=ins[i]
            i=c[1138][j+1][0]
            if o=='ldloc.2':st.append(k)
            elif o.startswith('ldc.i4'):st.append(numero(c[1138][j]))
            elif o=='sub':st.append(st.pop(-2)-st.pop())
            elif o=='switch':
                x=st.pop()
                cases=a[1:-1].split(', ')
                if 0<=x<len(cases):i=cases[x]
            elif o=='br':i=a
            else:
                y,x=st.pop(),st.pop()
                assert o in ('bgt.un.s','beq.s','beq')
                if (x>y if o=='bgt.un.s' else x==y):i=a
        return i
    pt={x['chave']:x['PT'] for x in rows('club/rotulos')}
    def label(i):
        if i=='IL_00A8':return 'sem sufixo'
        key=next(s.strip("'") for _,o,a,s in c[1138][ins[i][2]:] if o=='ldstr' and s.startswith("'80"))
        return pt[key]
    tab('despacho','byte IL1138 editor',([k,branch(k),label(branch(k))] for k in range(256)))
    bits={int(x['valor']):x for x in rows('club/rotulos') if x['rid']=='223'}
    mask=sum(1<<i for i in bits)
    tab('bits','indice mascara IL223 chave apos_217',([i,f'{1<<i:08X}',bits.get(i,{}).get('IL',''),bits.get(i,{}).get('chave',''),int(i in bits)] for i in range(32)))
    tab('combinacoes','selecao valor com_ocultos apos_219',([j,v,v|(~mask&0xffffffff),v&mask] for j in range(128) for v in [sum(1<<bit for a,bit in enumerate(sorted(bits)) if j>>a&1)]))
    roster=[]
    for x in rows('player/hibridos/perfis'):
        n=int(x['init_player'])
        j=next(j for j,t in enumerate(c[n]) if t[3].endswith('::OffsetPlayer'))
        normal=numero(c[n][j-1])
        for typ,val in [('comum',normal),('PERSON híbrido',int(x['marcador_hibrido']))]:
            roster.append([x['build'],n,c[n][j][0],hex(normal),typ,hex(val),'744' if val==normal else 'nulo'])
    tab('elenco','build rid IL OffsetPlayer base marcador resultado1078',roster)
    groups=defaultdict(list)
    for x in rows('club/operacoes'):
        n=int(x['rid'])
        t=next(t for t in c[n] if t[0]==x['IL'])
        assert t[2]==token(int(x['funcao']))
        key=(x['build'],x['endereco'],x['bytes'])
        groups[key].append((n,x))
    data=[]
    for (build,addr,width),items in groups.items():
        def points(mode):
            return ' '.join(str(n)+'/'+x['IL'] for n,x in items if x['modo']==mode)
        fields=sorted(set(x['campo'].split('::')[-1] for n,x in items if x['campo']))
        special={'C+20':'ID institucional','T+20':'ID pesquisado por 984','C+232':'releitura antes de W','F+192':'setter 578 sem W','F+72':'byte do editor','A+12':'217 recompõe 0xB0F','A+16':'218 chave inteira','T+60':'1138 usa byte','P':'787 filtra marcador','X':'nomes de clube, estádio, liga e país'}
        data.append([build,addr,width,' '.join(fields),points('R'),points('W'),special.get(addr,'')])
    tab('funcional','build endereco bytes campos leituras gravacoes observacao',data)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    p.add_argument('--fm',required=True)
    a=p.parse_args()
    gerar(fm=a.fm,original=a.original)
