"""05.1 — Evidência nativa 52395 e rastreabilidade cruzada."""
from coach import Path,load,rows,check_image,token,versoes,csv,argparse,struct
from collections import Counter,defaultdict
from hashlib import sha256
out=Path('coach/consolidacao')
def table(n):return rows('coach/'+n)
def native(path,tab):
    b=Path(path).read_bytes()
    assert sha256(b).hexdigest()=='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
    def buf(va,n):return b[va-4194304:va-4194304+n]
    def d(va):return struct.unpack('<I',buf(va,4))[0]
    proof=[]
    def check(va,seq,tag):
        assert buf(va,len(seq))==seq,hex(va)
        proof.append([hex(va),seq.hex(),tag])
    check(0xd2a7d2,bytes.fromhex('8dbee8000000538bcf'),'Q = O + 232 e ECX = Q')
    for va in [0xd2a7e3,0xcdc451]:
        check(va,b'\xe8'+struct.pack('<i',0xce5ab0-va-5),'construtor comum 0xCE5AB0')
    check(0xce5acd,b'\x33\xdb','EBX = 0')
    check(0xce5ad2,b'\x8b\xf1','ESI = ECX')
    check(0xce5bde,bytes.fromhex('895e18'),'DWORD em Q+24')
    for va,delta in zip([0xce5bff,0xce5c02,0xce5c05,0xce5c08],[20,21,19,18]):
        check(va,bytes([136,94,delta]),'byte em Q+'+str(delta))
    for i in range(5):check(0xce5beb+4*i,bytes([102,137,94,8+2*i]),'WORD em Q+'+str(8+2*i))
    evidence=[]
    labels=['CA','PA','WorldRep','CurRep','HomeRep']
    for t,cls in enumerate(('ACTUAL_NON_PLAYER','ACTUAL_PLAYER_AND_NON_PLAYER','HUMAN_NON_PLAYER')):
        vt=[x for x in table('tabelas') if x['classe']==cls]
        def one(key):
            res={int(x['inicio']) for x in table('heranca') if x['classe']==cls and x['base']==key}
            assert len(res)==1
            return res.pop()
        q,p=one('ACTUAL_NON_PLAYER'),one('PERSON')
        def at(delta):
            row=next(x for x in vt if int(x['delta'])==delta)
            v=int(row['tabela'],16)
            assert d(v-4)==int(row['localizador'],16) and d(d(v-4)+4)==delta
            return v
        v=at(q)
        assert at(p)==int(table('builds')[2][('comum','hibrido','humano')[t]])
        for j,label in enumerate(labels):
            getter=d(v+4*(j+1))
            setter=d(v+4*(51+j))
            assert buf(getter,3)==bytes.fromhex('668b41')
            delta=buf(getter+3,1)[0]
            assert buf(getter+4,1) in (b'\xc3',b'\xc2')
            store=setter+(36 if j==3 else 12)
            if j==3:assert buf(setter+31,2)==bytes.fromhex('8bf1')
            assert buf(store,4)==bytes([102,137,70 if j==3 else 65,delta])
            x=next(x for x in table('pares') if x['build']=='52395' and int(x['tipo'])==t and x['campo']==('Gamer' if t==2 else 'Coach')+label)
            editor=int(x['delta'])
            evidence.append([t,cls,p,q,hex(v),label,j+1,hex(getter),51+j,hex(setter),hex(store),delta,q+delta-p,editor,p-q+editor,p-q+editor-delta,x['IL_R'],x['IL_W']])
        ptr=d(v+32)
        assert buf(ptr,4)==bytes.fromhex('8b412cc3') and p+(-8,-16,-624)[t]==q+44
    for j,delta in zip([37,48,49,50],[18,19,20,21]):
        check(d(0x15e9fc4+4*j),bytes([138,65,delta,195]),'leitor de byte Q+'+str(delta))
    for v in [0x15ab414,0x15ea0d4]:
        for j,delta in enumerate([20,22,18,16,14]):
            addr=d(v+4*j)
            if j==1:
                assert buf(addr,8)==bytes.fromhex('8a44240484c07408')
                addr+=16
            check(addr,bytes([102,139,65,delta]),'Player slot '+str(j)+' tabela '+hex(v))
    tab('nativo','tipo classe P_O Q_O vtable_Q campo slot_R funcao_R slot_W funcao_W instrucao_W nativo_Q nativo_P editor_P editor_Q desvio IL1232 IL1233',evidence)
    tab('instrucoes_nativas','VA bytes significado',proof)
def gerar(dest=out,original=None,fm=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    if fm:native(fm,tab)
    m,c=load()
    if original:check_image(Path(original[0])/'FMRTE.exe',original[1],c,m)
    types={x['TypeDef']:x['nome'] for x in rows('inventario/tipos')}
    domain={'Coach','CoachAttributes','Persons'}
    core={n for n in m if types[m[n]['titular']] in domain}
    gui={n for n in m if types[m[n]['titular']] in ('staffInformation','staffAttributes')}
    members={token(n) for n in core}|{x['token'] for x in rows('inventario/campos') if types[x['titular']] in domain}|{k for k,v in types.items() if v in domain}
    refs={(n,i,a) for n in m if n not in core for i,o,a,s in c[n] if a in members}
    assert refs=={(int(x['rid']),x['IL'],x['token']) for x in table('referencias')}
    consumers={n for n,i,a in refs}
    bodies=defaultdict(list)
    for file in ('cil0','cil1','cil2'):
        for x in table(file):bodies[int(x['rid'])].append(tuple(x[key] for key in ['IL','opcode','operando','simbolo']))
    assert core|gui|consumers<=bodies.keys()
    assert set(bodies)=={int(x['rid']) for x in table('metodos')}
    for n in bodies:assert bodies[n]==c[n]
    tab('cobertura','RID nome IL nucleo tela consumidor fase05 listagem',([n,m[n]['nome'],len(c[n]),int(n in core),int(n in gui),int(n in consumers),int(n in bodies),m[n]['arquivo']] for n in m))
    print([(len(g),sum(len(c[n]) for n in g)) for g in [core,gui,consumers,core|gui|consumers,set(bodies)]])
    pairs=table('pares')
    player=rows('player/consolidacao/campos')
    cross=[]
    match={'Coach':'Coach','CoachAttributes':'CoachAttributes','Contract':'Contrato Coach','Personality':'Personalidade Coach','Relations via Player':'relacoes'}
    for x in pairs:
        if x['tipo']!='1' or x['grupo']=='raiz':continue
        group=match[x['grupo']]
        key=x['base']+format(int(x['delta']),'+d')
        y,=[r for r in player if r['build']==x['build'] and r['perfil']=='híbrido' and r['grupo']==group and r['origem']==key and r['RID_R']==x['RID_R']]
        assert y['bytes']==x['bytes'] and all(y[k]==x[k] for k in ['IL_R','RID_W','IL_W'])
        assert not y['destino'] or y['destino']==key
        cross.append([x['build'],group,x['campo'],y['campo'],key,x['RID_R'],x['IL_R'],x['RID_W'],x['IL_W']])
    tab('cruzamento','build grupo fase05 fase04 endereco RID_R IL_R RID_W IL_W',cross)
    print(len(cross))
    shared=[]
    for v in map(str,versoes):
        group=[x for x in player if x['perfil']=='híbrido' and x['build']==v]
        for x in group:
            g=x['grupo']
            if g not in ('Coach','Contrato Coach','Personalidade Coach') or x['origem'].startswith('R'):continue
            key=x['campo']
            if g=='Coach':
                if key in ('ca','pa','curRep','worldRep','homeRep'):
                    other='PlayerInfo'
                elif key in ('ID','primeiro','sobrenome','comum','país'):other='Player'
                else:other='PlayerInfo'
            else:other=g.replace('Coach','Player')
            y,=[r for r in group if r['grupo']==other and r['campo'].lower()==key.lower()]
            assert x['bytes']==y['bytes']
            status='bases distintas' if x['origem']!=y['origem'] else 'escrita distinta' if x['destino']!=y['destino'] else 'coincide'
            shared.append([v,g,key,x['origem'],y['origem'],x['destino'],y['destino'],x['IL_R'],y['IL_R'],x['IL_W'],y['IL_W'],status])
    tab('compartilhamento','build grupo campo coach_R player_R coach_W player_W IL_R_C IL_R_P IL_W_C IL_W_P resultado',shared)
    print(Counter(x[-1] for x in shared))
    flows=[]
    indexed=[]
    bindings={x['propriedade']:x for x in table('vinculos')}
    scales={x['propriedade']:x for x in table('atributos')}
    for row in table('builds'):
        v=row['build']
        for t,name in enumerate(['comum','hibrido','humano']):
            def flow(title,ids,behavior,issue=''):
                for n in ids:assert c[n]
                flows.append([v,t,row[name],title,' '.join(map(str,ids)),behavior,issue])
            flow('Localizar e inicializar',[586,1175,int(row['init']),609,1174],row['busca']+' / '+row['lista'],'C01')
            flow('Indexar e classificar',[1176,1177,1183],'Índice original em V, subtipo '+str(t),'C01 C02')
            flow('Busca por ID',[93,489,1184,1182],'Primeira correspondência','C01')
            flow('Busca por nome',[104,490,1185,1186,1190,1191,771,594],'Prefixos e nome comum','C03')
            flow('Pessoa da tela atual',[169,1098,773],'Sem tentativa direta por Persons','C04')
            flow('Navegação',[110,116],' '.join(x['no'] for x in table('paginas') if int(x['tipo'])==t))
            flow('Construção',[1231,1232,1314,1315],'P e T por subtipo','C02')
            flow('Identidade e país',[422,423,747,749,1232,1233] if t==1 else [240,257,258,259,263,264,1232,1233],'Player na tela pessoal' if t==1 else 'Coach','C05' if t==1 else 'C06')
            flow('Nascimento e seleções',[422,423,715,716] if t==1 else [263,264,1097,1232,1233],'Dia relativo e ano, quatro contadores')
            flow('CA, PA e reputações técnicas',[1232,1233,196],'Leitura deslocada demonstrada na 52395, sem gravação' if t==1 and v=='52395' else 'Sem gravação, base nativa pendente' if t==1 else 'Cinco pares Int16','C07 C08' if t==1 else '')
            flow('Atributos técnicos',[118,205,206,1315,1316],'40 bytes, T = D(P%+d)'%(-8,-16,-624)[t],'C09')
            flow('Predefinições e ajustes',list(range(193,205)), 'Sete perfis e dois ajustes','C09 C08' if t==1 else 'C09')
            flow('Campos do humano',[248,263,1232,1233],'Seis bytes ativos' if t==2 else 'Sem operação nesses seis bytes')
            flow('Personalidade',[1178,672,673,1232,1233],'S = D(P+204), oito bytes','C10')
            flow('Contrato',[1181,279,281,356,357,1233],'R = D(P+160), C = D(R) se válido','C11 C12')
            flow('Relações',[1232] if t==2 else [747 if t==1 else 1232,1154,1155,1152,557,1331,1332],['Coach','Player','Nulas, página ausente'][t],'C13' if t!=2 else '')
            flow('Salvamento geral',[131,206,1233,1413],'Reenvio dos componentes disponíveis','C14')
            if t==1:
                flow('Conjunto de jogador',[715,716,747,749],'CA e PA de jogador separadas das técnicas','C05')
                flow('Atributos e posições de jogador',[784,1133,1134,394,395,844,845,958,959],'Base de Player separada de T','C15')
                flow('Movimentos de jogador',[15,19,20,749],'Página específica de Player','C15')
            for x in pairs:
                if x['build']!=v or int(x['tipo'])!=t:continue
                if x['grupo']=='CoachAttributes':
                    prop=x['campo']
                    s=scales[prop]
                    assert s['IL1315']==x['IL_R'] and s['IL1316']==x['IL_W']
                    flag=s['escala']
                elif x['campo'].startswith('Gamer') and int(x['bytes'])==1:
                    prop=x['campo'][5:]
                    flag='0'
                else:continue
                bind=bindings[prop]
                get=next(n for n in core if m[n]['nome'].endswith('::get_'+prop))
                assert c[get][1][2]==c[get+1][-2][2]
                assert ('div' in [l[1] for l in c[get]])==(flag=='1')
                assert ('mul' in [l[1] for l in c[get+1]])==(flag=='1')
                indexed.append([v,t,prop,x['base'],x['delta'],get,get+1,flag,bind['controle'],bind['rid'],bind['IL'],bind['validador'],x['RID_R'],x['IL_R'],x['RID_W'],x['IL_W']])
    tab('funcional','build tipo marcador funcao RIDs comportamento achados',flows)
    tab('controles','build tipo propriedade base delta get set escala controle RID_tela IL_tela validador RID_R IL_R RID_W IL_W',indexed)
    extra=sorted({int(r) for x in flows for r in x[4].split()}-bodies.keys())
    tab('complemento','RID IL opcode operando simbolo',([n,*line] for n in extra for line in c[n]))
    print('complemento',len(extra),sum(len(c[n]) for n in extra))
    print(len(flows),len(indexed))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2,required=True)
    p.add_argument('--fm',required=True)
    a=p.parse_args()
    gerar(original=a.original,fm=a.fm)
