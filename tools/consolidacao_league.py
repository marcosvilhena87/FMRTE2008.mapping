"""Fase 08.1. Conferência dos perfis e das configurações brasileiras em 52395."""
from pathlib import Path
import csv, hashlib, struct, sys
from league import versoes, rows

def gerar(image, dest=Path('league/consolidacao')):
    dest.mkdir(exist_ok=True,parents=True)
    raw=Path(image).read_bytes()
    assert hashlib.sha256(raw).hexdigest()=='157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d'
    evidence={}
    def get(p,n):
        data=raw[p-0x400000:p-0x400000+n]
        assert len(data)==n
        evidence[p,n]=data.hex()
        return data
    def d(p):
        return int.from_bytes(get(p,4),'little')
    def call(p):
        assert get(p,1)==b'\xe8'
        return p+5+struct.unpack('<i',get(p+1,4))[0]
    def tab(name,header,data):
        with (dest/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(header.split())
            w.writerows(data)
    vt={x['classe']:int(x['tabela'],16) for x in rows('league/tabelas') if x['delta']=='0'}
    groups=['BRA_NAT_FIRST','BRA_NAT_SECOND','BRA_NAT_THIRD']
    targets=[d(vt[n]+352) for n in groups]
    assert targets==[0xe9f3e0,0xe9f730,0xe9fa00]
    starts=targets[:2]+[d(0xea0a40+4*j) for j in range(4)]
    assert starts[2:]==[0xe9fa3d,0xe9fefc,0xea02a1,0xea065e]
    stages=[]
    for j,(p,q,r,z,h) in enumerate(zip(
        [0xe9f41a,0xe9f76a,0xe9fac1,0xe9ff44,0xea02e9,0xea0683],
        [0xe9f497,0xe9f7e7,0xe9fb92,0xea002e,0xea03d3,0xea06f9],
        [0xe9f4fb,0xe9f84c,0xe9fbfe,0xea0099,0xea043e,0xea0757],
        [0xe9f452,0xe9f7a2,0xe9fb59,0xe9ffe3,0xea0388,0xea06aa],
        [0xe9f50f,0xe9f860,0xe9fb8b,0xea0024,0xea03c9,0xea06ef])):
        n=min(j,2)
        assert call(z)==0xdd3640
        default=int.from_bytes(get(p,6 if j in (0,1,5) else 5)[-2:],'little')
        assert default==[20,20,128,32,16,8][j]
        get(h-12,16)
        get(q-20,r-q+29)
        assert get(r,8).hex()=='c6461803c6461b01'
        keys=[]
        for a in ([q,q+22,q+43,q+65] if j<2 else [
            [q,0xe9fbaa,0xe9fbb9,0xe9fbc9],[q,0xea0046,0xea0055,0xea0065],
            [q,0xea03eb,0xea03fa,0xea040a],[q,0xea070a,0xea071a,0xea072b]][j-2]):
            if len(keys)==1:
                assert get(a,2)==bytes.fromhex('889c' if j<2 else '885c')
                keys.append(0)
            else:
                assert get(a,2)==bytes.fromhex('c684' if j<2 else 'c644')
                keys.append(get(a,8 if j<2 else 5)[-1])
        assert keys==[2,0,1,3]
        stages.append([groups[n],hex(targets[n]),max(0,j-2),hex(starts[j]),hex(p),default,hex(h),[20,20,8,4,4,8][j],hex(q),' '.join(map(str,keys)),hex(r),3,1])
    tab('fases','classe slot88 ramo entrada VA_padrao padrao VA_B11 B11_padrao VA_chaves chaves VA_pontos B24 B27',stages)
    actions=[]
    for j,p,u in [(0,0xe9f512,0xe9f519),(1,0xe9f863,0xe9f86a),(1,0xe9f873,0xe9f87a),(2,0xe9fc18,0xe9fc1f),(2,0xe9fc27,0xe9fc2e),(5,0xea073c,0xea076a)]:
        target=call(u)
        assert target in (0xdc7160,0xdc71c0)
        up=target==0xdc7160
        ctor=call(0xdc7184 if up else 0xdc71d4)
        kind='PROMOTION' if up else 'RELEGATION'
        assert d(ctor+10)==vt['LEAGUE_FATE_ACTION_'+kind]
        get(p-18,u-p+23)
        assert get(p,1)==b'\x68'
        actions.append([stages[j][0],stages[j][2],hex(u),hex(target),kind,hex(ctor),d(p+1),get(p-4 if j<2 and (j==0 or up) else p-1,1)[0]])
    tab('destinos','classe ramo chamada funcao acao construtor destino argumento',actions)
    divisions=[]
    for n,p,t,end,lvl,ph in zip(groups,[0xe9740d,0xe9784d,0xe9791d],[0xe9742b,0xe97865,0xe97943],[0xe97475,0xe978af,0xe9797f],[1,2,3],[1,1,4]):
        get(p,end+5-p)
        assert call(p+9)==0xd805b0 and d(t+2)==vt[n] and call(end)==0xd6bc50
        divisions.append([n,hex(p),d(p+1),hex(t),hex(vt[n]),lvl,ph,hex(end)])
    tab('divisoes','classe VA_push ID VA_mov tabela L177 L316 VA_set',divisions)
    assert d(0xd80621)==0x15f6a08 and d(0x15f6a34)==0x50e1a0
    desc=d(d(0x15f6a04)+12)
    assert get(desc+8,29).startswith(b'.?AV?$DEL_ARRAY@PAVSTAGE@@D@@')
    for start,end in [(0xd805c8,0xd80625),(0x50e1a0,0x50e1b9),(0xd7009a,0xd700b5),(0xd6bc50,0xd6bc65)]:
        get(start,end-start)
    for start in starts:
        get(start,70)
    assert [x[-1] for x in actions]==[4,4,4,4,2,4]
    assert [x[-2] for x in actions]==[107191,102423,107192,107191,1301432,107191]
    assert d(0x127f2e8)==0x4bba90 and d(0x127f314)==0x4bb9a0
    for start,end in [(0x4bb9a0,0x4bb9ba),(0x4bba90,0x4bbacb),(0xdd3664,0xdd367b),(0xdd0720,0xdd07ca),(0xdbc0d0,0xdbc121),(0xdbe240,0xdbe284),(0xd7afc0,0xd7afe2),(0xe31dc0,0xe31de6),(0xdc7160,0xdc7211),(0xf41c00,0xf41c78),(0xe495b0,0xe495c9),(0xe9fa1b,0xe9fa3d)]:
        get(start,end-start)
    tab('virtuais','classe deslocamento_hex VA',([n,hex(o),hex(d(vt[n]+o))] for n in ['LEAGUE_STAGE','CUP_STAGE','GROUP_STAGE'] for o in (0x98,0x9c,0xa0,0xb0,0xb8)))
    for lo,hi in [(0xdc2e60,0xdc30d4),(0xdc9d83,0xdc9f09),(0xdc5ad6,0xdc5bc1)]:
        get(lo,hi-lo)
    direct=['saldo','GM','vitórias','zero','zero','GM','zero','condicional','zero','aux+19 i8','aux+20 i8']
    extended=['saldo','GM','vitórias','R+68 i8','continua','R+58 i16','R+69 i8','condicional','DBEC50','aux+19 crescente','aux+20 crescente']
    tab('criterios','chave VA_DC2200 valor seletor_DC2D60 VA_DC2E60 seletor_DC2E60',
        ([i,hex(d(0xdc22c8+i*4)),v,'DC2200' if i<3 else 'R+69 i8' if i==6 else 'ignorado',hex(d(0xdc30d4+i*4)),extended[i]] for i,v in enumerate(direct)))
    matrix=[]
    for x in rows('league/funcional'):
        if x['propriedade']=='TeamName':continue
        delta=int(x['delta'])
        native={0:'DBC0EE',4:'DC412E',21:'DC4AB3',22:'DC4C89',23:'DC4C81',24:'DC4D3A',26:'DC4AC5',28:'DC4AD8',30:'DC2D7F'}
        size=4 if delta==0 else 2 if delta==30 else 1
        matrix.append([x['build'],x['propriedade'],delta,x['leitura'],x['escrita'],size,native[delta] if x['build']=='52395' else '',2 if delta in (26,28) else size] if x['build']=='52395' else [x['build'],x['propriedade'],delta,x['leitura'],x['escrita'],size,'',''])
    assert len(matrix)==36
    tab('larguras','build campo delta leitura escrita bytes_editor VA_nativa bytes_nativos',matrix)
    tab('evidencias','VA tamanho bytes',([hex(p),n,data] for (p,n),data in sorted(evidence.items())))
if __name__=='__main__':gerar(sys.argv[1])
