"""Fase 04.6. Contrato e fronteira com empréstimo."""
import argparse
import csv
from pathlib import Path

from inicializacao import load,read,rid,token,check_image
from memoria import rows
from playerinfo import idiomas,builds,versoes
from atributos import numero

out=Path('player/contrato')
def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tabela(nome,colunas,dados):
        with (dest/(nome+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(colunas.split())
            w.writerows(dados)
    m,c=load()
    scope=sorted({3,4,5,7,110,114,116,126,131,262,*range(265,287),*range(328,370),421,585,
                  *range(597,606),627,644,743,744,746,747,749,780,974,*range(1093,1098),1101,
                  1106,1146,1152,*range(1170,1176),1177,1181,1183,1231,1232,1233,1405,1407,1409,1410,1411,1413})
    enum=[1,4,8,16,0,2,64]
    if original:
        root,repo=original
        check_image(Path(root)/'FMRTE.exe',repo,c,scope)
        pt,en=idiomas(root)
        from tools.cil import CILReader
        t=CILReader.from_file(Path(root)/'FMRTE.exe').tables
        const={t.resolve(r,'Parent').token:int.from_bytes(t.resolve(r,'Value'),'little')
               for r in t.rows('Constant')}
        assert [const[k] for k in range(0x04000149,0x04000150)]==enum
    else:
        pt,en=[{x['chave']:x[k] for x in rows('player/contrato/idiomas') if x[k]} for k in ('pt','en')]
    blocos={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    met={rid(x['token']):x for x in rows('inventario/metodos')}
    il=[]
    calls=[]
    for n in scope:
        for at,o,a,s in c[n]:
            if (n,at) in blocos:
                b=blocos[n,at]
            il.append([n,at,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if at==b['ultima'] else ''])
            if a.startswith('0x06'):
                calls.append([n,at,o,rid(a),s])
    tabela('cil','rid IL bloco opcode operando simbolo try sucessores_fim',il)
    tabela('chamadas','rid IL opcode destino simbolo',calls)
    tabela('metodos','rid token nome assinatura acesso instrucoes listagem',
           ([n,token(n),m[n]['nome'],met[n]['assinatura'],met[n]['acesso'],len(c[n]),m[n]['arquivo']] for n in scope))
    keys=[s.strip("'") for at,o,a,s in c[269] if o=='ldstr']
    assert keys==list(map(str,range(2000,2064)))
    labels=keys+['2064','2065']+list(map(str,range(9600,9613)))+['l'+str(i) for i in range(201,219)]
    tabela('idiomas','chave pt en bit_unhappy mascara',([k,pt.get(k),en.get(k),i if i<64 else '',f'0x{1<<i:016X}' if i<64 else ''] for i,k in enumerate(labels)))
    l=c[266]
    tabela('eventos','IL controle rid evento',([at,l[j-2][3].split('::')[-1] or 'this',rid(a),l[j+2][3]] for j,(at,o,a,s) in enumerate(l) if o=='ldftn'))
    campos={x['nome']:x for x in rows('inventario/campos') if x['titular'] in ('0x02000014','0x02000015')}
    offs={s.split('::')[-1]:(numero(c[365][j-1]),at,a) for j,(at,o,a,s) in enumerate(c[365]) if o=='stsfld'}
    assert len(offs)==17 and offs['OffsetPlayerContract'][0]==396
    assert [rid(a) for _,o,a,_ in c[366] if o=='call']==[365]*4
    ops=[]
    size={597:1,598:2,599:4,601:8,602:8,603:4,604:2,605:1}
    for n in [356,357,363,364]:
        l=c[n]
        for j,(at,o,a,s) in enumerate(l):
            if o!='ldsfld':continue
            key=s.split('::')[-1]
            d,init,tok=offs[key]
            write=n in (357,364)
            k=j+(4 if write else 2)
            fn=rid(l[k][2])
            field=l[k-1 if write else k+1]
            if write:assert l[k+1][1]=='pop'
            if field[1]=='call':
                field=next(x for x in c[rid(field[2])] if x[1] in ('stfld','ldfld'))
            name=field[3].split('::')[-1]
            f=campos[name]
            assert f['token']==field[2] and size[fn]*8==int(f['tipo_ou_base'].split('int')[1])
            ops.append([n,'W' if write else 'R',name,f['token'],f['tipo_ou_base'],key,tok,init,d,size[fn],at,l[k][0],fn])
    audit=[]
    for b,ver in enumerate(versoes):
        p=1173-b
        j=next(i for i,x in enumerate(c[p]) if x[3].endswith('::OffsetCoachContractPTR'))
        assert numero(c[p][j-1])==160
        for kind,base,res in [('jogador',396,367),('híbrido',160,1181),('híbrido via Coach',160,1181),('técnico',160,1181),('humano',160,1181),('empréstimo',396,368)]:
            for op in ops:
                if (op[0]>=363)==(res==368):
                    audit.append([ver,kind,base,res,p if res==1181 else 365,c[p][j][0] if res==1181 else offs['OffsetPlayerContract'][1],*op])
    tabela('auditoria','build rota delta_P resolver init_P IL_P rid sentido campo token tipo offset token_offset IL365 delta_C bytes IL_offset IL_chamada auxiliar',audit)
    tabela('estrutura','nome delta IL365 token uso',([key,*val,','.join(str(x[0]) for x in ops if x[5]==key) or ('367,368' if key=='OffsetPlayerContract' else 'sem acesso')] for key,val in offs.items()))
    status=[]
    for v in range(256):
        loan,tr=0,4
        if v in enum:
            if v in enum[:4]:tr=v
        else:
            for e in sorted(enum):
                if v-e in enum[4:]:loan=v-e
                elif v-e in enum[:4]:tr=v-e
        status.append([v,loan,tr,loan+tr,int(v==loan+tr)])
    tabela('status','entrada emprestimo transferencia soma_se_evento igual',status)
    tabela('referencias','rid IL opcode token simbolo',([n,i,o,a,s] for n,l in c.items() for i,o,a,s in l if 'contract' in s.lower() or '::Loan' in s))
    print(len(scope),len(il),len(audit),sum(x[-1] for x in status))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--original',nargs=2)
    gerar(original=parser.parse_args().original)
