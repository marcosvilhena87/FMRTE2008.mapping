"""07.1. Consolidação de Nation e Nations, com evidência RTTI de 52395."""
from nation import Path,rows,versoes,load,numero,token,check_image,csv,argparse,struct
from hashlib import sha256
from collections import Counter
out=Path('nation/consolidacao')
def table(name):return list(rows('nation/'+name))

def native(fm,tab):
    b=Path(fm).read_bytes()
    assert sha256(b).hexdigest()=='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
    def data(v,l):return b[v-4194304:v-4194304+l]
    def d(v):return int.from_bytes(data(v,4),'little')
    proof=[]
    def check(v,seq,desc):
        assert data(v,len(seq)//2).hex()==seq,hex(v)
        proof.append([hex(v),seq,desc])
    def call(v,target):
        check(v,'e8'+struct.pack('<i',target-v-5).hex(),'chama '+hex(target))
    types=[]
    for name,site,ctor,slot in [('CONTINENT',0xc57f69,0xc50b10,24),('NATION',0xc5810d,0xc50e70,48)]:
        call(site,ctor)
        check(site+5,'eb0233c08b8e04010000','sucesso salta sobre a atribuição de zero')
        check(site+23,'8946%02x'%slot,'tabela no gerenciador +%d'%slot)
        for rel,prefix,kind in [(25,'c706','DATABASE_TABLE'),(44,'c74610','STEP_ARRAY'),(88,'c700','DEL_STEP_ARRAY')]:
            v=ctor+rel
            vt=d(v+len(prefix)//2)
            col=d(vt-4)
            td=d(col+12)
            label=data(td+8,100).split(b'\0')[0].decode()
            assert label.startswith('.?AV?$'+kind+'@') and 'V'+name+'@@' in label
            check(v,prefix+struct.pack('<I',vt).hex(),kind+' '+name)
            types.append([name,slot,hex(site),hex(ctor),hex(v),hex(vt),hex(col),hex(td),label])
        check(ctor+94,'894604','vetor indireto em +4')
    for va,seq,desc in [
        (0xca68ca,'8d86c8000000508bcf','passa endereço N+200'),
        (0xc20b98,'83f8ff750cc70600000000','índice -1 vira nulo'),
        (0xc20ba9,'8b49188b49043b41087d0e8b1150ff522c8906','gerenciador +24, tabela +4, tamanho +8 e resolução'),
        (0xcaa6aa,'8b86c800000085c074058b4018eb0383c8ff508bcf','serializa D(continente+24) ou -1'),
        (0x1096c90,'8b4114c3','ID em +20'),
        (0xca98bb,'8d96f8000000528bcf','endereço do byte N+248'),
        (0xf44ce6,'6a0152ff5008','tamanho de entrada 1'),
        (0xcaa662,'33c08a86f80000008bcf50','carrega N+248 com extensão por zero'),
        (0xf451a2,'6a018d54240852ff5004','tamanho de saída 1')]:
        check(va,seq,desc)
    for v,t in [(0xca68d3,0xc20b60),(0xcaa6bf,0xf451f0),(0xca98c4,0xf44ce0),(0xcaa66d,0xf451a0)]:call(v,t)
    for va,offset in [(0xca90ef,284),(0xca8ec2,308),(0xca8ed8,312)]:
        assert d(va+2)==offset
        check(va,data(va,9).hex(),'endereço N+%d'%offset)
        call(va+9,0xf44d30)
    check(0xf44d3b,'6a0457ff5008','tamanho de entrada 4')
    window=data(0xca4ca0,0xcad500-0xca4ca0)
    assert window.count(struct.pack("<I",248))==2
    tab('rtti','tipo slot_gerenciador chamada construtor instrucao vtable localizador descritor nome',types)
    tab('nativo','VA bytes interpretacao',proof)

def gerar(dest=out,fm=None,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(n,h,data):
        with (dest/(n+'.csv')).open('w',newline='',encoding='utf8') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(h.split())
            w.writerows(data)
    if fm:native(fm,tab)
    m,c=load()
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,sorted(int(x['rid']) for x in table('metodos')))
    ops={}
    for src in ('operacoes','elenco'):
        for x in table(src):
            n=int(x['rid'])
            key=(int(x['build']),n,x['IL'])
            a=next(t[2] for t in c[n] if t[0]==key[2])
            r=int(a,16)&0xffffff
            assert a==token(r) and r in (594,597,598,599,603,604,605)
            mode='R' if r<603 else 'W'
            assert x.get('modo','R')==mode
            assert x['bytes']=={594:'texto',597:'1',598:'2',599:'4',603:'4',604:'2',605:'1'}[r]
            if key not in ops:ops[key]=[mode,r,x['bytes'],'','','']
            else:assert key[1:]==(1053,'IL_00FA')
            row=ops[key]
            if src=='operacoes':row[3]=x['endereco']
            else:row[4]=x['expressao']
            row[5]=x.get('campo',x.get('simbolo','')) or row[5]
    groups={506:'lista alternativa',507:'ID por índice',508:'ponteiro por índice',510:'ID por ponteiro',511:'nome por índice',512:'texto nacional',519:'carga nacional',540:'dados nacionais',541:'salvar país',610:'varredura alternativa',747:'Player',749:'Player',1232:'Coach',1233:'Coach',607:'varredura Teams',787:'filtro do elenco',975:'país do clube',977:'nome longo',978:'nome curto',980:'texto compartilhado',995:'lista Teams',997:'ID de equipe',999:'ponteiro de equipe',1000:'entidade de equipe',1001:'nome da entidade',1002:'índice por entidade',1003:'índice por equipe',1004:'seleção',1005:'classificação',1075:'estádio',1076:'salvar estádio',1078:'jogadores',1022:'teste financeiro',1024:'dados financeiros',1053:'dados de Club',1056:'vetor de filiações',1059:'filiação'}
    tab('funcional','build rid IL funcao modo auxiliar bytes principal via_Club campo',([v,n,i,groups[n],*x] for (v,n,i),x in sorted(ops.items())))
    labels={int(x['codigo']):x for x in table('categorias')}
    dispatch=list(rows('club/consolidacao/despacho'))
    tab('categorias','build byte IL1138 editor VA52395 modelo52395',([v,x['byte'],x['IL1138'],x['editor'],*[labels.get(int(x['byte']),{}).get(k,'') if v==52395 else '' for k in ('VA','modelo')]] for v in versoes for x in dispatch))
    links=[]
    for p in rows('player/identidade/perfis'):
        def offset(n,name):
            return next(numero(c[n][j-1]) for j,t in enumerate(c[n]) if t[3].endswith('::'+name) and t[1]=='stsfld')
        a=offset(int(p['players']),'OffsetNationPtr')
        q=offset(int(p['persons']),'OffsetCoachNationPTR')
        for model,typ,base,x,y,r,w in [
            ('Player','comum','ACTUAL_PLAYER',a,a,'747/0250','749/012E'),
            ('Player','híbrido','PERSON',q,a,'747/0206','749/012E'),
            *[('Coach',t,'PERSON',q,q,'1232/029A','1233/0093') for t in ('comum','híbrido','humano')]]:
            links.append([p['build'],model,typ,base,x,y,y-x,r,w])
    tab('nacionalidade','build modelo subtipo base leitura escrita desvio RID_IL_R RID_IL_W',links)
    print(len(ops),Counter(x[0] for x in ops.values()))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--fm',required=True)
    p.add_argument('--original',nargs=2,required=True)
    a=p.parse_args()
    gerar(fm=a.fm,original=a.original)
