"""Extrator específico do FMRTE 2008 original. Python 3.10+, sem dependências."""
import csv
import hashlib
import struct
import sys
from collections import defaultdict, Counter
from pathlib import Path

data = Path(sys.argv[1]).read_bytes()
if hashlib.sha256(data).hexdigest() != 'e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07':
    raise ValueError('SHA-256 diferente do original')
out = Path(sys.argv[2] if len(sys.argv) > 2 else 'inventario')
out.mkdir(parents=True, exist_ok=True)


def write(name, header, rows):
    with (out / (name + '.csv')).open('w', encoding='utf8', newline='') as f:
        writer = csv.writer(f, lineterminator='\n')
        writer.writerow(header.split())
        writer.writerows(rows)


def number(pos, size=4):
    return int.from_bytes(data[pos:pos+size], 'little')


# O hash fixa o layout e os índices de 16 bits desta imagem.
root = data.index(b'BSJB')
pos = root + 16 + number(root+12)
streams = {}
count = number(pos+2, 2)
pos += 4
for _ in range(count):
    end = data.index(0, pos+8)
    streams[data[pos+8:end]] = root + number(pos)
    pos = (end+4) & ~3
start = streams[b'#~']
mask = number(start+8, 8)
pos = start+24
sizes = {}
for i in range(64):
    if mask >> i & 1:
        sizes[i] = number(pos)
        pos += 4
formats = {
    0:'5H', 1:'3H', 2:'I5H', 4:'3H', 6:'I5H', 8:'3H', 9:'2H',
    10:'3H', 11:'3H', 12:'3H', 13:'2H', 15:'HIH', 16:'IH', 17:'H',
    18:'2H', 20:'3H', 21:'2H', 23:'3H', 24:'3H', 26:'H',
    27:'H', 28:'4H', 32:'I4HI3H', 35:'4HI4H', 40:'II2H', 41:'2H',
    42:'4H', 43:'2H'
}
tables = {}
for i, size in sizes.items():
    fmt = struct.Struct('<'+formats[i])
    tables[i] = {r: fmt.unpack_from(data, pos+(r-1)*fmt.size) for r in range(1,size+1)}
    pos += size*fmt.size


def name(offset):
    p = streams[b'#Strings']+offset
    return data[p:data.index(0,p)].decode()


def token(table, rid):
    if not rid:
        return ''
    if rid not in tables[table]:
        raise ValueError((table,rid))
    return f'0x{table:02X}{rid:06X}'


def coded(value):
    return token((2,1,27)[value & 3], value >> 2)


def compressed(reader):
    first = next(reader)
    if first < 128:
        return first
    if first < 192:
        return ((first & 63)<<8) | next(reader)
    return ((first & 31)<<24) | next(reader)<<16 | next(reader)<<8 | next(reader)


def blob(index):
    reader = iter(memoryview(data)[streams[b'#Blob']+index:])
    return bytes(next(reader) for _ in range(compressed(reader)))


nested = dict(tables[41].values())
names = {}
for table in (1,2):
    for r, (_,a,b,*_) in tables[table].items():
        names[token(table,r)] = '.'.join(filter(None,(name(b),name(a))))


def fullname(r):
    prefix = fullname(nested[r])+'+' if r in nested else ''
    return prefix+names[token(2,r)]


names.update({token(2,r):fullname(r) for r in tables[2]})
edges = set()
primitive = '? void bool char int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string'.split()


def datatype(reader, origin):
    k = next(reader)
    if 1 <= k <= 14:
        return primitive[k]
    if k in (17,18):
        target = coded(compressed(reader))
        edges.add((origin,'tipo',target))
        return ('class ' if k==18 else 'valuetype ')+names[target]
    if k in (15,16,29):
        return datatype(reader,origin)+{15:'*',16:'&',29:'[]'}[k]
    if k in (19,30):
        return ('!' if k==19 else '!!')+str(compressed(reader))
    if k == 21:
        base = datatype(reader,origin)
        return base+'<'+', '.join(datatype(reader,origin) for _ in range(compressed(reader)))+'>'
    if k == 20:
        base = datatype(reader,origin)
        rank = compressed(reader)
        for _ in range(2):
            for _ in range(compressed(reader)):
                compressed(reader)
        return base+'['+','*(rank-1)+']'
    return {24:'native int',25:'native uint',28:'object'}[k]


for r,(index,) in tables[27].items():
    key = token(27,r)
    reader = iter(blob(index))
    names[key] = datatype(reader,key)
    assert next(reader,None) is None


def ranges(rows, column, target):
    for rid,row in rows.items():
        stop = rows[rid+1][column] if rid<len(rows) else sizes[target]+1
        for child in range(row[column],stop):
            yield child,rid


owners = {}
for t,col in [(4,4),(6,5)]:
    owners[t] = dict(ranges(tables[2],col,t))
for t,m in [(20,18),(23,21)]:
    owners[t] = {child:tables[m][parent][0] for child,parent in ranges(tables[m],1,t)}
params = defaultdict(dict)
for p,r in ranges(tables[6],5,8):
    flags,seq,label = tables[8][p]
    params[r][seq] = (token(8,p),name(label),flags)
accessors = defaultdict(list)
for mode,m,assoc in tables[24].values():
    t,r = (23 if assoc&1 else 20),assoc>>1
    assert owners[6][m] == owners[t][r]
    role = {1:'set',2:'get',4:'other',8:'add',16:'remove',32:'raise'}[mode]
    accessors[t,r].append((role,m))
    edges.add((token(t,r),role,token(6,m)))
for r,parent in nested.items():
    edges.add((token(2,r),'aninhado_em',token(2,parent)))
for r,interface in tables[9].values():
    edges.add((token(2,r),'implementa',coded(interface)))
for r,(_,_,_,base,_,_) in tables[2].items():
    if base:
        edges.add((token(2,r),'herda',coded(base)))
print(sizes,Counter(mode for mode,_,_ in tables[24].values()))
visibility = ['privateScope','private','private protected','internal','protected','protected internal','public']
type_visibility = ['internal','public','public','private','protected','internal','private protected','protected internal']
bits = {
    2:{8:'sequential',16:'explicit',32:'interface',128:'abstract',256:'sealed',
       1024:'specialname',2048:'rtspecialname',4096:'import',8192:'serializable',
       65536:'unicode',131072:'autochar',1048576:'beforefieldinit'},
    4:{16:'static',32:'initonly',64:'literal',128:'notserialized',256:'hasRVA',
       512:'specialname',1024:'rtspecialname',4096:'marshal',8192:'pinvoke',32768:'default'},
    6:{8:'unmanagedexport',16:'static',32:'final',64:'virtual',128:'hidebysig',
       256:'newslot',512:'strict',1024:'abstract',2048:'specialname',4096:'rtspecialname',
       8192:'pinvoke',16384:'security',32768:'requiresecobject'},
    20:{512:'specialname',1024:'rtspecialname'},
    23:{512:'specialname',1024:'rtspecialname',4096:'default'}
}
generics = defaultdict(list)
for r,(seq,flags,parent,label) in tables[42].items():
    key = token(6 if parent&1 else 2,parent>>1)
    generics[key].append(name(label))
    edges.add((token(42,r),'parametro_generico_de',key))
write('genericos','token indice flags titular nome',[
    (token(42,r),i,hex(f),token(6 if p&1 else 2,p>>1),name(a))
    for r,(i,f,p,a) in tables[42].items()])
write('referencias','token nome escopo_ou_blob',[
    (token(1,r),names[token(1,r)],token((0,26,35,1)[scope&3],scope>>2))
    for r,(scope,_,_) in tables[1].items()]+[
    (token(27,r),names[token(27,r)],blob(i).hex()) for r,(i,) in tables[27].items()]+[
    (token(35,r),name(row[6]),'.'.join(map(str,row[:4]))) for r,row in tables[35].items()])


def access(m):
    return visibility[tables[6][m][2]&7]


def signature(t,r,index,label):
    raw = blob(index)
    it = iter(raw)
    mode = next(it)
    key = token(t,r)
    if t == 4:
        assert mode == 6
        result = datatype(it,key)
        sig = result+' '+label
    else:
        assert mode & 15 == (8 if t==23 else 0)
        if mode & 16:
            assert compressed(it)==len(generics[key])
            label += '<'+','.join(generics[key])+'>'
        count = compressed(it)
        result = datatype(it,key)
        args = []
        for i in range(1,count+1):
            arg = datatype(it,key)
            if t==6 and i in params[r]:
                arg += ' '+params[r][i][1]
            args.append(arg)
        sig = ('instance ' if mode&32 else 'static ')+result+' '+label+'('+', '.join(args)+')'
        if t==6:
            assert all(0<=i<=count for i in params[r])
    assert next(it,None) is None, key
    return result,sig,raw.hex()


write('parametros','token metodo posicao nome flags',[
    (p,token(6,m),seq,label,hex(flags)) for m,items in params.items()
    for seq,(p,label,flags) in items.items()])
for t,file in [(2,'definicoes'),(4,'campos'),(6,'metodos'),(23,'propriedades'),(20,'eventos')]:
    rows = []
    for r,row in tables[t].items():
        key = token(t,r)
        impl = rva = links = raw = ''
        if t==2:
            flags,a,_,base,_,_ = row
            label = names[key]
            parent = token(2,nested.get(r,0))
            typ = names.get(coded(base),'')
            sig = label+(' : '+typ if typ else '')
            vis = type_visibility[flags&7]
        else:
            parent = token(2,owners[t][r])
            edges.add((key,'declarado_em',parent))
            flags,a,index = row[2:5] if t==6 else row
            label = name(a)
            if t==6:
                rva,impl = map(hex,row[:2])
            if t==20:
                typ = names[coded(index)]
                sig = 'event '+typ+' '+label
                edges.add((key,'tipo',coded(index)))
            else:
                typ,sig,raw = signature(t,r,index,label)
            if t in (4,6):
                vis = visibility[flags&7]
            else:
                pairs = accessors[t,r]
                assert pairs
                vis = ' '.join(role+'='+access(m) for role,m in pairs)
                links = ' '.join(role+'='+token(6,m) for role,m in pairs)
        mods = ' '.join(v for bit,v in bits[t].items() if flags&bit)
        rows.append((key,parent,label,vis,mods,hex(flags),typ,sig,raw,links,rva,impl))
    write(file,'token titular nome acesso modificadores flags tipo_ou_base assinatura blob acessores RVA implFlags',rows)
write('relacoes','origem relacao destino',sorted(edges))
print(Counter(role for _,role,_ in edges))
write('importacoes','metodo modulo biblioteca simbolo flags',[
    (token(6,member>>1),token(26,module),name(tables[26][module][0]),name(symbol),hex(flags))
    for flags,member,symbol,module in tables[28].values() if member&1])
