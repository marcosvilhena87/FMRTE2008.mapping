"""Piloto P07 com observador somente leitura, exclusivo do FM 52395."""
from pathlib import Path
import ctypes as ct
from ctypes import wintypes as wt
from datetime import datetime,timezone
import json,os,shutil,struct,subprocess,time,uuid
if __package__:
    from .piloto_52395 import processos,digest,exigir
else:
    from piloto_52395 import processos,digest,exigir


ID=79000583
INICIAL=[10,19,10]
PEDIDO=[13,7,16]
CRUZADO=[13,16,7]
ROOT=0x01B1ED4C
TAG=0x015AB414

def amostra(ler):
    header=ler(ROOT,8)
    vetor,n=struct.unpack('<II',header)
    exigir(vetor and 0<n<=500000,'Vetor de jogadores inválido.')
    lista=ler(vetor,4*n)
    achados=[]
    for (p,) in struct.iter_unpack('<I',lista):
        if p and ler(p,4)==struct.pack('<I',TAG) and ler(p+256,4)==struct.pack('<I',ID):
            achados.append(p)
    exigir(len(achados)==1,'Esperado um jogador comum com ID 79000583.')
    p=achados[0]
    a=int.from_bytes(ler(p+204,4),'little')
    exigir(a!=0,'Posições sem base.')
    campos=ler(a+28,25)
    exigir(len(campos)==25 and campos==ler(a+28,25) and header==ler(ROOT,8)
           and lista==ler(vetor,4*n) and ler(p+204,4)==struct.pack('<I',a)
           and ler(p+256,4)==struct.pack('<I',ID) and ler(p,4)==struct.pack('<I',TAG),
           'Estrutura instável, pause o jogo.')
    return (p,a),list(campos)

def observar(pid):
    k=ct.WinDLL('kernel32',use_last_error=True)
    op=k.OpenProcess;op.argtypes=[wt.DWORD,wt.BOOL,wt.DWORD];op.restype=wt.HANDLE
    rpm=k.ReadProcessMemory
    rpm.argtypes=[wt.HANDLE,ct.c_void_p,ct.c_void_p,ct.c_size_t,ct.POINTER(ct.c_size_t)]
    rpm.restype=wt.BOOL
    close=k.CloseHandle;close.argtypes=[wt.HANDLE];close.restype=wt.BOOL
    h=op(0x0010,False,pid)
    if not h:raise ct.WinError(ct.get_last_error())
    try:
        def ler(addr,size):
            exigir(0<addr and addr+size<=2**32 and 0<size<=2000000,'Intervalo inválido.')
            buf=ct.create_string_buffer(size);n=ct.c_size_t()
            if not rpm(h,addr,buf,size,ct.byref(n)):raise ct.WinError(ct.get_last_error())
            exigir(n.value==size,'Leitura parcial.')
            return buf.raw
        return amostra(ler)
    finally:close(h)

def trio(campos):return campos[19:22]
def tela(s):
    valores=list(map(int,s.split()))
    exigir(len(valores)==3 and all(1<=x<=20 for x in valores),'Use três valores entre 1 e 20.')
    return [valores[0],valores[2],valores[1]]
def parecer(inicio,antes,depois,editor,fim):
    if trio(inicio)!=INICIAL or antes!=inicio:return 'inconclusivo: linha de base alterada'
    if any(v[:19]+v[22:]!=inicio[:19]+inicio[22:] for v in (depois,editor,fim)):
        return 'inconclusivo: mudanças nos outros 22 bytes'
    if depois!=editor:return 'resultado instável na reabertura do editor'
    if depois!=fim:return 'resultado diferente após reabrir a partida'
    v=trio(fim)
    if v==CRUZADO:return 'efeito cruzado persistente nos bytes observados'
    if v==PEDIDO:return 'efeito direto persistente nos bytes observados'
    if v==INICIAL:return 'sem mudança observada, controle positivo ausente'
    return 'efeito parcial ou diferente da previsão'

def main():
    exigir(os.name=='nt','Requer Windows com o FM 52395.')
    print('Comece com FM e FMRTE fechados. Use o Flamengo.fm original da coleta F12-58fc0990.')
    src=Path(input('Partida original: ').strip().strip('"')).resolve(strict=True)
    anterior=src.with_name('F12-58fc0990.jsonl')
    if not anterior.exists():
        anterior=Path(input('Caminho do F12-58fc0990.jsonl anterior: ').strip().strip('"'))
    with anterior.open(encoding='utf-8-sig') as f:historico=[json.loads(line) for line in f if line.strip()]
    exigir(len(historico)==12 and historico[0].get('build')==52395 and historico[-1].get('resultado')=='inversão não observada','Controle anterior não confirmado.')
    leituras=[z for z in historico if 'MAC_MAD' in z]
    exigir(len(leituras)==6 and all(z.get('jogador')==str(ID) and z['MAC_MAD']==INICIAL[1:] for z in leituras),'Histórico de jogador divergente.')
    BASE=historico[0].get('base')
    exigir(src.suffix.lower()=='.fm' and digest(src)==BASE,'Partida diferente da base anterior.')
    tag='P07-'+uuid.uuid4().hex[:8];copy=src.with_name(tag+'.fm')
    dest=src.with_name(tag+'-Depois.fm');log=src.with_name(tag+'.jsonl')
    exigir(not dest.exists() and not log.exists(),'Nome já existente.')
    with src.open('rb') as a,copy.open('xb') as b:shutil.copyfileobj(a,b)
    exigir(digest(copy)==BASE,'Falha de cópia.')
    def record(stage,**data):
        with log.open('a',encoding='utf8') as f:
            print(json.dumps(dict(utc=datetime.now(timezone.utc).isoformat(),etapa=stage,**data),ensure_ascii=False),file=f)
    record('preparo',base=BASE,build=52395,jogador=ID,copia=copy.name,ordem=['MAE','MAC','MAD'])
    print('Registro:',log)
    def abrir(f):
        print('Abra apenas',f.name,'no FM, pause e desative o salvamento automático.')
        print('Abra FMRTE original, Load Game uma vez, Maxi Biancucchi ID 79000583, Positions.')
        exigir(input('Confirme o nome do save com extensão: ').strip()==f.name,'Partida incorreta.')
    def ler_tela():
        return tela(input('New Positions de cima para baixo: Left Right Cent (primeiro Cent), separados por espaço: '))
    def medir(stage,ids,ui=None,prev=None):
        exigir(processos()==ids,'Processos mudaram.')
        addr,data=observar(ids['fm'][0])
        exigir(processos()==ids,'Processos mudaram durante a leitura.')
        record(stage,processos=ids,tela=ui,campos=data,trio=trio(data),mesma_base=prev is None or addr==prev)
        exigir(prev is None or addr==prev,'O objeto mudou dentro da sessão.')
        print('Memória MAE MAC MAD:',*trio(data))
        return addr,data
    abrir(copy)
    ids=processos();ui=ler_tela();addr,initial=medir('inicial',ids,ui)
    exigir(ui==trio(initial)==INICIAL and digest(copy)==BASE,'Linha de base divergente. Não salve.')
    print('Na cópia, edite apenas New Positions. Left 13, Right 16, PRIMEIRO Cent 7.')
    print('Use Tab para sair de cada campo. Não altere o segundo Cent. Ainda não salve.')
    ui=ler_tela();_,before=medir('editado_sem_salvar',ids,ui,addr)
    exigir(ui==PEDIDO and before==initial,'Divergência antes do clique. Não salve.')
    exigir(digest(src)==digest(copy)==BASE,'O save mudou.')
    exigir(input('Na aba Positions clique UMA vez no disquete do editor e digite UMA: ').strip()=='UMA','Clique não confirmado.')
    _,after=medir('apos_clique',ids,prev=addr)
    time.sleep(1)
    _,repeat=medir('repeticao',ids,prev=addr)
    exigir(after==repeat,'Memória instável após clique.')
    print('Não salve outra vez. Mantenha o FM pausado. Reabra SOMENTE FMRTE, Load Game e o mesmo jogador.')
    ui2=ler_tela();ids2=processos()
    exigir(ids2['fm']==ids['fm'] and ids2['fmrte']!=ids['fmrte'],'Sessões incompatíveis.')
    _,reloaded=medir('editor_reaberto',ids2,ui2,addr)
    print('Feche o editor. No FM use Salvar como na pasta',src.parent,'com o nome',dest.name)
    while True:
        input('Aguarde o salvamento, feche o FM e pressione Enter: ')
        if dest.is_file() and dest.stat().st_size>0:break
        print('Arquivo ausente. Confira pasta e extensão antes de continuar:',dest)
    exigir(not dest.is_symlink() and not dest.samefile(src) and not dest.samefile(copy),'Saída inválida.')
    h=digest(dest);record('arquivo',sha256=h)
    exigir(digest(src)==digest(copy)==BASE,'O save inicial foi alterado.')
    abrir(dest);ui3=ler_tela();ids3=processos()
    exigir(ids3['fm']!=ids['fm'] and ids3['fmrte'] not in (ids['fmrte'],ids2['fmrte']),'Reinício não confirmado.')
    _,final=medir('partida_reaberta',ids3,ui3)
    exigir(digest(dest)==h and digest(src)==digest(copy)==BASE,'Arquivo modificado.')
    result=parecer(initial,before,after,reloaded,final)
    if ui2!=trio(reloaded) or ui3!=trio(final):result+=' / divergência entre tela e memória'
    record('resultado',parecer=result);print(result,log)
    print('Feche sem salvar novamente.')
if __name__=='__main__':
    try:main()
    except (ValueError,OSError,EOFError,KeyboardInterrupt,subprocess.SubprocessError) as e:
        print('Ensaio interrompido. Preserve o registro. Não repita a gravação.',e)
        raise SystemExit(1)
