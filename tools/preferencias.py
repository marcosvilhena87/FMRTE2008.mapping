"""Fase 09. Rastreabilidade das preferências e recursos originais."""
import csv, sys, hashlib, xml.etree.ElementTree as ET
from pathlib import Path
from collections import defaultdict
from league import load, read, rid, rows, token, idiomas, check_image
out=Path('preferencias')
def gerar(dest=out,original=None):
    dest.mkdir(exist_ok=True,parents=True)
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    m,c=load()
    types={x['TypeDef']:x['nome'] for x in rows('inventario/tipos') if x['nome'] in 'frmOptions SerializationMethod CustomXmlSerializer Multilang Language AppConfig GameCurrencies Config Settings'.split()}
    core={n for n in m if m[n]['titular'] in types}
    members=[]
    targets=set(types)
    fields={}
    for file in ('campos','metodos','propriedades'):
        for x in rows('inventario/'+file):
            if file=='campos':fields[x['token']]=x['tipo_ou_base']
            if x['titular'] not in types:continue
            members.append([types[x['titular']],file,*[x[k] for k in ('token','nome','acesso','modificadores','assinatura','acessores')]])
            targets.add(x['token'])
    tab('inventario','tipo tabela token nome acesso modificadores assinatura acessores',members)
    focus={114,*range(1093,1097)}
    targets.update(token(n) for n in focus)
    refs=[]; usage=[]; controls=[]; money=[]; switches=[]; scales=[]; setters=[]
    direct=defaultdict(list)
    possible=defaultdict(list)
    for n in sorted(m):
        for j,(i,o,a,s) in enumerate(c[n]):
            prev=c[n][j-1]
            loc=f'{n}/{i}'
            if a in targets and n not in core:refs.append([n,i,o,a,s])
            if a==token(627):
                key=prev[3][1:-1] if prev[1]=='ldstr' else ''
                if key:direct[key].append(loc)
                usage.append([n,i,key or 'Control.Name',m[n]['nome'],c[n][j+1][3]])
            if a==token(628):setters.append([n,i,c[n][j-2][3][1:-1],prev[3][1:-1]])
            if s.endswith('::set_Name') and prev[1]=='ldstr':
                ctrl=c[n][j-2]
                typ=fields.get(ctrl[2],'')
                key=prev[3][1:-1]
                if typ.split('.')[-1] in ('Label','Button','TabPage'):
                    possible[key].append(loc)
                    controls.append([n,i,typ,key,ctrl[3],m[n]['arquivo']])
            if a in {token(x) for x in range(642,650)}:
                switches.append([n,i,m[n]['nome'],s.split('::')[-1],c[n][j+1][1],c[n][j+1][2]])
                if a==token(648) and m[n]['nome'].split('::')[-1].startswith(('get_','set_')):
                    scales.append([n,i,m[n]['nome'],c[n][j+1][1],c[n][j+2][1]])
            if a in {token(x) for x in range(1093,1097)}:
                save=n in (217,281,423,578)
                name=(c[n][j+1] if save else prev)[3].split('::')[-1]
                money.append([n,i,'salvar' if save else 'exibir',name,rid(a),s.split('::')[-1],'reaplica' if save and rid(a)<1095 else 'normal'])
    tab('referencias','rid IL opcode token simbolo',refs)
    tab('consultas','rid IL chave metodo proximo_simbolo',usage)
    tab('controles','rid IL tipo nome campo listagem',controls)
    tab('setString','rid IL chave texto_CIL',setters)
    tab('preferencias','rid IL metodo acesso seguinte operando',switches)
    tab('escalas','rid IL metodo operador conversao',scales)
    tab('moedas','rid IL sentido membro conversor nome resultado',money)
    scope=sorted(core|focus|{x[0] for x in refs}|{7,84,86,1101,1121,1122,1124,1341,1342})
    tab('integracoes','rid metodo getString idiomaRecursivo moeda debug escala conversoes',(
        [n,m[n]['nome'],*[sum(a==token(v) for i,o,a,s in c[n]) for v in (627,114,644,646,648)],sum(t[0]==n for t in money)]
        for n in scope if any(a in {token(v) for v in (627,114,644,646,648,1093,1094,1095,1096)} for i,o,a,s in c[n])))
    if original:
        root=Path(original[0])
        check_image(root/'FMRTE.exe',original[1],c,sorted(m))
        from tools.cil import CILReader
        t=CILReader.from_file(root/'FMRTE.exe').tables
        enums=[]
        for x in t.rows('Constant'):
            p=t.resolve(x,'Parent')
            if p.table=='Field' and p.rid in (544,545,687,688,689):
                enums.append([p.rid,t.resolve(p,'Name'),int.from_bytes(t.resolve(x,'Value'),'little')])
        tab('constantes','field nome valor',enums)
        data=(root/'config.xml').read_bytes()
        assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()=='0592c3e7f58922f64d6c48205ade2f524d731505'
        cfg=ET.fromstring(data)
        assert cfg.attrib['className']=='FM_Editor.Config'
        tab('config','propriedade distribuicao construtor IL641 getter setter IL68',([x.tag,x.text,d,i,642+2*j,643+2*j,' '.join(u[0] for u in c[68] if u[2]==token(643+2*j))] for j,(x,d,i) in enumerate(zip(cfg,['','Euro','False','5'],['000C','0013','001A','0021']))))
        idiomas(root)
        xml=[]
        for lang in ('portugues','english'):
            doc=ET.parse(root/'Languages'/(lang+'.xml'))
            items=list(doc.iter('DictionaryEntry'))
            dic={x.get('key'):(''.join(x.itertext()),j) for j,x in enumerate(items,1)}
            assert len(items)==len(dic)
            xml.append(dic)
        pt,en=xml
        keys=set(pt)|set(en)
        def line(k):
            p,pi=pt.get(k,('',0));e,ei=en.get(k,('',0))
            return [k,pi,ei,p,e,'PT' if not ei else 'EN' if not pi else 'ambos',' '.join(direct[k]),' '.join(possible[k]),' '.join(f'{n}/{i}' for n,i,key,val in setters if key==k),int(p==e and pi and ei>0)]
        tab('idiomas','chave indicePT indiceEN PT EN presente literal nome_candidato setString igual',map(line,sorted(keys)))
    blocks={(rid(x['metodo']),x['inicio']):x for x in read('blocos')}
    parts=[[]]; methods=[]; routes=[]
    for n in scope:
        if len(parts[-1])+len(c[n])>4000:parts.append([])
        methods.append([n,token(n),m[n]['nome'],len(c[n]),'cil'+str(len(parts)-1)+'.csv','núcleo' if n in core else 'integração'])
        for i,o,a,s in c[n]:
            if (n,i) in blocks:b=blocks[n,i]
            parts[-1].append([n,i,b['inicio'],o,a,s,b['clausulas_try'],b['sucessores'] if i==b['ultima'] else ''])
            if a.startswith('0x06'):routes.append([n,i,o,rid(a),s])
    for j,l in enumerate(parts):tab('cil'+str(j),'rid IL bloco opcode operando simbolo try sucessores_fim',l)
    tab('metodos','rid token nome instrucoes arquivo grupo',methods)
    tab('chamadas','rid IL opcode destino simbolo',routes)
    exc=read('excecoes')
    tab('excecoes',' '.join(exc[0]),(x.values() for x in exc if rid(x['metodo']) in scope))
    print(len(core),len(scope),sum(map(len,parts)),len(controls))
if __name__=='__main__':gerar(original=sys.argv[1:3])
