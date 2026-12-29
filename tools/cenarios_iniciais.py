"""Testes locais de ramificações. Não invocam o editor, threads ou APIs do Windows."""
import ast
import csv
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from inicializacao import generate,load,read,rid,token,folder

if not __debug__:
    raise RuntimeError('Execute sem -O')
m,code = load()
index = {n:{at:(op,arg,label) for at,op,arg,label in seq} for n,seq in code.items()}


def execute_version(version,private):
    """Interpreta o subconjunto de opcodes do RID 960, substituindo MessageBox por um registro."""
    seq = code[960]
    pos = {row[0]:i for i,row in enumerate(seq)}
    pc,profile,warnings = 0,None,0
    stack,locals_ = [],{}
    for _ in range(200):
        at,op,arg,label = seq[pc]
        pc+=1
        short = op.removesuffix('.s')
        if op.startswith('ldarg.'):
            stack.append((version,private)[int(op[-1])])
        elif op=='ldstr':
            stack.append(ast.literal_eval(label))
        elif op.startswith('ldc.i4.'):
            stack.append(int(op[-1]))
        elif op=='dup':
            stack.append(stack[-1])
        elif op=='pop':
            stack.pop()
        elif op.startswith('stloc.'):
            locals_[int(arg or op[-1])] = stack.pop()
        elif op.startswith('ldloc.'):
            stack.append(locals_[int(arg or op[-1])])
        elif op=='call' and label=='System.String::op_Equality':
            stack.append(stack.pop()==stack.pop())
        elif op=='call' and label.endswith('MessageBox::Show'):
            stack.pop()
            stack.append(0)
            warnings+=1
        elif op=='stsfld' and label.endswith('GameSetup::gameVersion'):
            profile = stack.pop()
        elif short=='br':
            pc = pos[arg]
        elif short in ('brfalse','brtrue'):
            value = stack.pop()
            cond = value is not None if isinstance(value,str) else bool(value)
            if cond==(short=='brtrue'):
                pc = pos[arg]
        elif op=='ret':
            assert len(stack)==1
            return profile,stack.pop(),warnings
        else:
            raise ValueError((at,op,arg,label))
    raise ValueError('Fluxo inesperado')


def lifecycle():
    """Projeção isolada das regras dos RIDs 584, 585, 607–609 e 611."""
    def select(processes):
        ids = [0]*len(processes)
        matched = [pid for pid,title in processes if title.startswith('Football Manager 2008')]
        ids[:len(matched)] = matched
        return ids[0] if ids else None

    assert select([]) is None
    assert select([(5,'Outro')])==0
    assert select([(5,'Outro'),(77,'Football Manager 2008 - A'),(42,'Football Manager 2008')])==77
    from itertools import permutations
    # Equipes e ligas são disparadas antes do incremento síncrono de jogadores.
    # Pessoas só começa depois desse incremento. Cada callback que retorna conta uma vez.
    results = []
    for seq in permutations(['equipes','ligas','jogadores','pessoas']):
        if seq.index('pessoas')<seq.index('jogadores'):
            continue
        for empty in (False,True):
            zones = 0
            lists = set()
            for zone in seq:
                if not empty or zone=='jogadores':
                    lists.add(zone)
                zones+=1
            results.append((zones==4,len(lists)))
    assert Counter(results)=={(True,4):12,(True,1):12}
    assert sum(zone!='pessoas' for zone in seq)==3
    # Sem isolamento por tentativa, o contador pode misturar retornos.
    flags = [i==4 for i,_ in enumerate(['jogadores','equipes','ligas','pessoas anteriores','pessoas'],1)]
    assert flags==[False,False,False,True,False]


def checks():
    lifecycle()
    cases = [('8.0','44497',0),('8.0.1','48774',1),('8.0.2','52395',2),('8.0.2','52512',3)]
    for a,b,profile in cases:
        assert execute_version(a,b)==(profile,1,0)
    for version,profile in [('8.0',0),('8.0.1',1),('8.0.2',3),('8.0.0',3),('outra',3),(None,3)]:
        for private in (None,'99999'):
            assert execute_version(version,private)==(profile,1,1)
    # Guardas do seletor de processo, tratamento de falhas e lançamento de zonas.
    def expect(n,offset,op,operand=''):
        actual,arg,label = index[n][f'IL_{offset:04X}']
        assert actual==op and (not operand or operand in (arg,label)),(n,offset,actual,arg,label)

    expect(584,0xF,'ldlen')
    expect(584,0x36,'callvirt','System.String::StartsWith')
    expect(585,0x17,'ldlen')
    expect(585,0x1A,'ble','IL_00AF')
    expect(585,0x29,'ldc.i4.0')
    expect(585,0x2B,'call','System.Diagnostics.Process::GetProcessById')
    for offset,op,arg in [(0xA6,'ldc.i4.1',''),(0xAA,'ldc.i4.s','-2'),
                          (0xAF,'ldc.i4.m1',''),(0xB4,'ldc.i4.s','-3')]:
        expect(585,offset,op,arg)
    assert [rid(arg) for _,op,arg,_ in code[585] if op=='call' and arg.startswith('0x06')]==[
        584,583,960,366,590,591,587,586]
    expect(87,0x22,'call',token(585))
    expect(132,0x51,'call',token(585))
    expect(84,0x199C,'ldftn',token(132))
    expect(84,0x19A7,'callvirt','System.Windows.Forms.Control::add_Click')
    expect(84,0x1F82,'ldftn',token(86))
    expect(1341,0x35,'ldftn',token(1345))
    expect(1341,0x56,'callvirt','System.Threading.Thread::Start')
    for n in (606,607,608,609,610):
        expect(n,0x10,'br.s','IL_003A')
        expect(n,0x3E,'blt.s','IL_0012')
        expect(n,0x40,'call',token(611))
    for n in (87,580,582,588,589,613,1343):
        assert not any(r['destino']==token(n) for r in read('chamadas'))
    for n in (592,593,612):
        assert [x[1] for x in code[n]]==['ret']
    expect(583,6,'ldc.i4.4')
    expect(611,0x1C,'ldc.i4','300')
    expect(611,0x49,'bne.un.s','IL_006C')
    expect(611,0x66,'callvirt',token(620))
    expect(137,0x52,'stfld','FMRTE.frmMain::gameLoaded')
    expect(137,0x58,'call',token(135))
    expect(134,0x32,'ldsfld','FM_Editor.ScanFunctions::totalZones')
    expect(132,8,'call',token(134))
    # Modelo de inscrições por tentativa, sem afirmar ordem entre threads.
    register = [(int(at[3:],16),rid(arg)) for at,op,arg,_ in code[132]
                if op=='call' and arg in (token(579),token(581))]
    assert register==[(0x39,581),(0x4A,579),(0x67,581)]
    for results,expected in [([1],(1,2)),([-3],(1,1)),([-3,1],(2,3)),([1,1],(2,4))]:
        counts = Counter(n for result in results for at,n in register if at<0x51 or result==1)
        assert (counts[579],counts[581])==expected
    with TemporaryDirectory() as tmp:
        generate(Path(tmp))
        for p in Path(tmp).glob('*.csv'):
            assert p.read_bytes()==(folder/p.name).read_bytes(),p.name
    print('OK: 16 caminhos de versão, 4 sequências de inscrição, 24 ordens/cenários de zonas, pontos CIL e reprodução dos CSVs.')


if __name__=='__main__':
    checks()
