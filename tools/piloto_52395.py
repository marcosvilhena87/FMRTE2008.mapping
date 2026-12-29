"""Coleta assistida A/B. Somente arquivos e identificação de processos. Python 3.10+."""
from pathlib import Path
from datetime import datetime,timezone
import hashlib,json,os,shutil,subprocess,uuid

FM='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
EDITOR='e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07'
def exigir(ok,msg):
    if not ok:raise ValueError(msg)
def digest(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for part in iter(lambda:f.read(1024*1024),b''):h.update(part)
    return h.hexdigest()
def criar(origem,prefixo):
    exigir(origem.is_file() and origem.suffix.lower()=='.fm' and origem.stat().st_size>0,'Partida inválida.')
    base=digest(origem);copias=[]
    for lado in ('Controle','Teste'):
        dest=origem.with_name(prefixo+'-'+lado+'.fm')
        with origem.open('rb') as src,dest.open('xb') as dst:shutil.copyfileobj(src,dst)
        exigir(digest(dest)==base,'Cópia divergente.')
        copias.append(dest)
    exigir(digest(origem)==base,'A origem foi alterada.')
    return base,copias
def processos():
    cmd="""[Console]::OutputEncoding=[System.Text.Encoding]::UTF8
    @(Get-Process -Name fm,FMRTE -ErrorAction SilentlyContinue | ForEach-Object {
    [PSCustomObject]@{nome=$_.ProcessName;pid=$_.Id;inicio=$_.StartTime.ToUniversalTime().Ticks.ToString();arquivo=$_.Path}
    }) | ConvertTo-Json -Compress"""
    out=subprocess.check_output(['powershell.exe','-NoProfile','-NonInteractive','-Command',cmd],encoding='utf8')
    rows=json.loads(out or '[]')
    exigir(isinstance(rows,list) and len(rows)==2,'Abra exatamente um fm.exe e um FMRTE.exe.')
    ids={}
    for r in rows:
        name=r['nome'].lower()
        exigir(name in ('fm','fmrte') and name not in ids and r['arquivo'],'Processo ausente ou duplicado.')
        h=digest(Path(r['arquivo']))
        exigir(h=={'fm':FM,'fmrte':EDITOR}[name],'SHA-256 incompatível em '+name)
        ids[name]=[r['pid'],r['inicio'],h]
    return ids
def par(text):
    p=list(map(int,text.split()))
    exigir(len(p)==2 and all(1<=v<=20 for v in p),'Use dois números de 1 a 20.')
    return p
def classificar(a,b):
    centro=a[0]
    if centro[0]==centro[1] or any(v!=centro for v in a) or b[0]!=centro:return 'inconclusivo: controle ou linha de base'
    if b[1]==centro[::-1] and b[2]==b[1]:return 'relato compatível com inversão persistente'
    if b[1]==centro[::-1]:return 'inversão imediata relatada, persistência não confirmada'
    if b[1]==centro and b[2]==centro:return 'inversão não observada'
    return 'inconclusivo: resultado diferente da previsão'
def main():
    exigir(os.name=='nt','A coleta requer Windows. Nenhum processo foi alterado.')
    print('Feche o FM e o editor. Escolha uma partida salva e fechada. Não abra o original no ensaio.')
    src=Path(input('Caminho completo da partida .fm: ').strip().strip('"')).resolve(strict=True)
    tag='F12-'+uuid.uuid4().hex[:8]
    base,copias=criar(src,tag)
    log=src.with_name(tag+'.jsonl')
    print('Registro:',log)
    def registrar(etapa,**dados):
        with log.open('a',encoding='utf8') as f:
            print(json.dumps(dict(utc=datetime.now(timezone.utc).isoformat(),etapa=etapa,**dados),ensure_ascii=False),file=f)
    registrar('preparado',base=base,copias=[d.name for d in copias],build=52395,achado='P07')
    usados=set();player=None;result=[]
    def observar(arquivo,fase,manter=None):
        if not manter:print('Abra somente',arquivo.name,'no FM. Pause, não avance o dia e desative o salvamento automático.')
        print('Abra uma nova instância do editor original. Carregue o jogo uma vez e abra Posições do mesmo jogador comum.')
        exigir(input('Confirme o nome do arquivo aberto com extensão: ').strip()==arquivo.name,'Arquivo não confirmado.')
        ids=processos()
        for key in ('fm','fmrte'):
            idproc=tuple(ids[key])
            if manter and key=='fm':exigir(ids[key]==manter[key],'Sessão do FM mudou.')
            else:exigir(idproc not in usados,'Reabra o processo '+key+' para evitar dados antigos.')
            usados.add(idproc)
        pid=input('ID numérico do jogador comum: ').strip()
        exigir(pid.isdecimal() and (player is None or pid==player),'Jogador divergente.')
        valores=par(input('Novas posições, primeiro MAC (centro), depois MAD (direita), separados por espaço: '))
        exigir(processos()==ids,'Processos alterados durante a leitura.')
        registrar(fase,arquivo=arquivo.name,processos=ids,jogador=pid,MAC_MAD=valores,fonte='leitura manual da interface')
        return pid,valores,ids
    for j,d in enumerate(copias):
        exigir(digest(src)==base and digest(d)==base,'Origem ou cópia alterada.')
        print('Reinicie FM e editor para iniciar',d.name)
        player,v,ids=observar(d,d.stem+' inicial')
        exigir(v[0]!=v[1] and (not j or v==result[0][0]),'Use um jogador comum com valores distintos e iguais nos dois arquivos.')
        if j:
            print('Somente na aba Posições, sem editar campos, clique Salvar no FMRTE UMA vez. Não use atalhos ou coletivas.')
            exigir(input('Depois do clique, digite UMA: ').strip()=='UMA','Ação não confirmada.')
        else:input('Controle: não clique Salvar no editor. Pressione Enter para continuar.')
        exigir(processos()==ids and digest(d)==base,'Sessão ou arquivo alterado antes da releitura.')
        registrar(d.stem+' acao',cliques_declarados=j)
        print('Mantenha o FM aberto e pausado. Feche e reabra apenas o FMRTE. Não carregue a partida de novo.')
        _,w,_=observar(d,d.stem+' imediato',ids)
        dest=d.with_name(d.stem+'-Depois.fm')
        exigir(not dest.exists(),'Destino já existente.')
        print('Feche o editor. No FM, use Salvar como na mesma pasta com o nome',dest.name)
        input('Aguarde o salvamento terminar e feche o FM. Pressione Enter.')
        exigir(dest.is_file() and dest.stat().st_size and not dest.is_symlink() and not dest.samefile(d) and not dest.samefile(src),'Saída ausente ou inválida.')
        h=digest(dest)
        exigir(digest(src)==digest(d)==base,'A origem ou a cópia inicial foi modificada.')
        registrar(d.stem+' arquivo',sha256=h)
        print('Reinicie o FM e o editor para verificar persistência.')
        _,z,_=observar(dest,d.stem+' reaberto')
        exigir(digest(dest)==h and digest(src)==base,'Arquivo alterado na reabertura.')
        result.append([v,w,z])
        if not j:exigir(v==w==z,'Controle instável. Não execute o teste.')
        print('Feche o FM e o editor, sem novo salvamento.')
    exigir(all(digest(f)==base for f in [src,*copias]),'Arquivo inicial alterado.')
    parecer=classificar(*result);registrar('conclusao_assistida',resultado=parecer)
    print(parecer,log)
if __name__=='__main__':
    try:main()
    except (EOFError,ValueError,OSError,subprocess.SubprocessError,KeyboardInterrupt) as exc:
        print('Coleta interrompida. Nenhuma conclusão automática.',exc)
        raise SystemExit(1)
