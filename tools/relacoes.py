"""Fase 04.8. Reconstrução estática e interpretação dos seletores."""
import argparse,csv
from pathlib import Path
from inicializacao import load,read,rid,token,check_image
from playerinfo import versoes,idiomas
from memoria import rows
from atributos import numero

out=Path('player/relacoes')

def seletor(l):
    pos={x[0]:j for j,x in enumerate(l)}
    def run(t,u,nacao):
        pc=pos['IL_0019']
        loc={}
        pilha=[]
        pop=pilha.pop
        for _ in range(100):
            i,o,a,s=l[pc]
            pc+=1
            if o in ('ldarg.0','ldfld'):continue
            if o.startswith('stloc'):loc[a or o[-1]]=pop()
            elif o.startswith('ldloc'):pilha.append(loc[a or o[-1]])
            elif o.startswith('ldc'):pilha.append(numero(l[pc-1]))
            elif o=='sub':
                v=pop()
                pilha.append(pop()-v)
            elif o=='switch':
                alvos=a[1:-1].split(', ')
                v=pop()
                if 0<=v<len(alvos):pc=pos[alvos[v]]
            elif o.startswith('brtrue'):
                if pop():pc=pos[a]
            elif o.startswith('brfalse'):
                if not pop():pc=pos[a]
            elif o.startswith(('beq','bne')):
                if (pop()==pop())==o.startswith('beq'):pc=pos[a]
            elif o.startswith('br'):pc=pos[a]
            elif o.startswith('call'):
                if s.endswith('::set_SelectedIndex'):return pop(),i
                if rid(a) in (1003,1004):pop()
                pilha.append({1322:t,1324:u,1328:0,1003:0,1004:nacao}[rid(a)])
            else:raise ValueError((i,o))
        raise ValueError('Fluxo inesperado')
    return run

def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    scope=sorted({3,4,5,7,110,116,122,131,*range(482,499),504,505,509,512,*range(542,562),
        594,597,599,603,605,627,*range(741,748),749,754,755,756,758,771,774,775,780,781,
        967,974,980,982,984,*range(991,995),996,999,1000,1001,1003,1004,1085,
        *range(1147,1156),*range(1170,1174),1175,1177,1183,1184,1185,1187,1188,1189,1231,1232,1233,
        *range(1317,1333),1405,1407,1409,1410,1411,1413})
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/relacoes/idiomas')} for k in ('pt','en')]
    keys=[str(x) for x in [*range(6001,6020),6050,6051]]
    tab('idiomas','chave pt en',([k,pt[k],en.get(k,'')] for k in keys))
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    il=[]
    for n in scope:
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            il.append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
    tab('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tab('metodos','rid token nome instrucoes listagem',([n,token(n),m[n]['nome'],len(c[n]),m[n]['arquivo']] for n in scope))
    tab('referencias','rid IL opcode token simbolo',([n,i,o,a,s] for n,l in c.items() for i,o,a,s in l if 'relation' in s.lower() and 'TextImageRelation' not in s))
    tab('eventos','IL controle rid evento',([i,c[561][j-2][3].split('::')[-1] if '::' in c[561][j-2][3] and j<next(k for k,x in enumerate(c[561]) if x[0]=='IL_0443') else 'relation',rid(a),c[561][j+2][3]] for j,(i,o,a,s) in enumerate(c[561]) if o=='ldftn'))
    def cod(n):
        l=c[n]
        j=next(j for j,x in enumerate(l) if x[1]=='switch')
        alvos=l[j][2][1:-1].split(', ')+[l[j+1][2]]
        return [numero(next(x for x in l if x[0]==i)) for i in alvos]
    a,b=cod(554),cod(555)
    ch=[s.strip("'") for i,o,arg,s in c[546] if o=='ldstr'][2:]
    assert ch==keys[3:11]
    tab('tipos','indice chave pt en type1_554 type3_555 busca',([k,key,pt[key],en[key],a[k],b[k],[550,550,552,552,551,None,551,None][k]] for k,key in enumerate(ch)))
    sel=seletor(c[553])
    casos=[]
    for t in range(5):
        for u in range(256):
            for nat in range(2 if t==4 else 1):
                k,i=sel(t,u,nat)
                casos.append([t,u,nat if t==4 else '',i,k,a[k],b[k],int((t,u)==(a[k],b[k]))])
    tab('conversoes','type1 type3 selecao_nacional IL553 indice type1_saida type3_saida codigos_iguais',casos)
    audit=[]
    perfis=[]
    for ver,init in zip(versoes,(993,994,992,991)):
        def offset(tok):
            j=next(j for j,x in enumerate(c[init]) if x[2]==tok)
            return numero(c[init][j-1])
        perfis.append([ver,init,offset('0x040003F2'),offset('0x040003E6')])
        for rota,n,at in [('jogador',747,'IL_0180'),('híbrido via Player',747,'IL_011E'),('técnico',1232,'IL_0106')]:
            l=c[n]
            j=next(j for j,x in enumerate(l) if x[0]==at)
            delta=numero(l[j])
            reads=[x for x in l[j:j+18] if x[2]==token(599)]
            assert len(reads)==3 and numero(l[j+5])==8 and numero(l[j+10])==4
            for x,p in zip(reads,['P+'+str(delta),'H+8','H+4']):
                audit.append([ver,rota,n,x[0],'R',p,4,599,''])
            for f in (1331,1332):
                l=c[f]
                for j,(i,o,arg,s) in enumerate(l):
                    if o!='call':continue
                    fn=rid(arg)
                    w=4 if fn in (599,603) else 1
                    d=0 if w==4 else numero(l[j-(2 if f==1331 else 4)])
                    field=l[j+(1 if f==1331 else -1)]
                    audit.append([ver,rota,f,i,'R' if f==1331 else 'W','E+'+str(d),w,fn,field[3].split('::')[-1]])
    tab('auditoria','build rota rid IL sentido endereço bytes auxiliar campo',audit)
    tab('perfis','build init OffsetNation OffsetClubPtr',perfis)
    print(len(scope),len(il),len(audit),len(casos))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--original',nargs=2)
    gerar(original=p.parse_args().original)
