"""Interpretação isolada de corpos CIL sobre uma arena local. Sem acesso a processos."""
from collections import defaultdict,Counter
from pathlib import Path
import csv,io,sys
from league import load,check_image
if not __debug__:raise RuntimeError('Execute sem -O')
def read(f):
    with open(f+'.csv',encoding='utf8',newline='') as s:return list(csv.DictReader(s))
def emit(name,header,rows):
    z=io.StringIO(newline='');w=csv.writer(z,lineterminator='\n')
    w.writerow(header.split());w.writerows(rows)
    p=Path('dinamica',name+'.csv');data=z.getvalue().encode()
    if '--gerar' in sys.argv:p.write_bytes(data)
    assert p.read_bytes()==data
    print(name,len(rows))
m,code=load()
args=[a for a in sys.argv[1:] if a!='--gerar']
if args:check_image(Path(args[0])/'FMRTE.exe',args[1],code,sorted(m))
offset={x['campo']:int(x['v802a']) for x in read('memoria/offsets') if x['v802a']}
wanted={(int(x['rid']),x['IL']):(int(x['auxiliar']),int(x['bytes']),x['campo']) for x in read('operacoes/locais') if x['sentido']=='W'}
starts={n:{i:j for j,(i,*_) in enumerate(v)} for n,v in code.items()}
width={597:1,598:2,599:4,602:8,603:4,604:2,605:1}
class Arena:
    def __init__(self,profile=0,fail=None,markers=True):
        self.mem=bytearray([0xA5])*8192;self.obj={'0x040003F9':1024};self.profile=profile;self.fail=fail
        self.trace=[];self.nested=[];self.ops=0
        for i,v in [(1072,4096),(4120,offset['0x04000362'] if markers else 0),(4108,offset['0x04000363'] if markers else 0)]:
            self.mem[i:i+4]=v.to_bytes(4,'little')
    def run(self,n,obj=None,arg=None):
        if obj is None:obj=self.obj
        st=[];pc=0;local=None
        while True:
            il,o,a,s=code[n][pc];pc+=1;self.ops+=1
            if self.ops>20000:raise ValueError('Limite do ensaio')
            if o=='ldarg.0':st.append(obj)
            elif o=='ldarg.1':st.append(arg)
            elif o=='ldfld':
                name=s.split('::')[-1].lower()
                default={'pointer':1024,'teampointer':2048,'type':self.profile}.get(name,17)
                st.append(st.pop().get(a,default))
            elif o=='stfld':
                v=st.pop();st.pop()[a]=v
            elif o=='ldsfld':st.append(offset[a])
            elif o=='ldloc.0':st.append(local)
            elif o=='stloc.0':local=st.pop()
            elif o.startswith('ldc.i4.'):st.append(int(o[-1]))
            elif o in ('add','sub'):
                y=st.pop();x=st.pop();st.append(x+y if o=='add' else x-y)
            elif o.startswith('brfalse'):
                if not st.pop():pc=starts[n][a]
            elif o.startswith('bne.un'):
                if st.pop()!=st.pop():pc=starts[n][a]
            elif o=='switch':
                v=st.pop();cases=a.strip('()').split(', ')
                if 0<=v<len(cases):pc=starts[n][cases[v]]
            elif o=='pop':st.pop()
            elif o=='callvirt':
                ref=st.pop();target=int(a[4:],16)
                if n==395:self.run(target,ref)
                else:self.nested.append((n,il,target))
            elif o=='call':
                target=int(a[4:],16)
                if '::get_' in s:st.append(self.run(target,st.pop()));continue
                size=width[target]
                if target>=602:val=st.pop()
                address=st.pop()
                assert 0<=address<=len(self.mem)-size
                if target<602:
                    st.append(int.from_bytes(self.mem[address:address+size],'little'));continue
                assert wanted[n,il][:2]==(target,size)
                sent=0 if self.fail==(n,il) else size
                self.mem[address:address+sent]=val.to_bytes(size,'little')[:sent]
                self.trace.append((n,il,address,size,val,sent));st.append(sent)
            elif o=='ret':
                assert len(st)<=1
                return st.pop() if st else None
            else:raise ValueError((n,il,o))
rows=[];tested=set()
for n in sorted({rid for rid,il in wanted}):
    for profile in range({716:2,1233:3}.get(n,1)):
        normal=Arena(profile);normal.run(n)
        for j,(rid,il,addr,size,val,sent) in enumerate(normal.trace):
            if (rid,il) in tested:continue
            tested.add((rid,il))
            fault=Arena(profile,(rid,il));fault.run(n)
            assert fault.trace[j][-1]==0 and sent==size
            assert normal.trace[:j]+normal.trace[j+1:]==fault.trace[:j]+fault.trace[j+1:]
            assert code[n][starts[n][il]+1][1]=='pop'
            rows.append([rid,il,profile,wanted[rid,il][2],size,addr,val,sent,0,len(fault.trace)-j-1,'ret'])
assert tested==wanted.keys() and len(tested)==262
emit('falhas_simuladas','rid IL perfil token bytes indice_arena valor retorno_base retorno_falha chamadas_W_posteriores saida',rows)
cases=[]
for center,right in [(3,17),(17,3),(10,10),(1,20)]:
    for mode in ('controle','salvar','salvar_duas_vezes','falha_direita','falha_centro','objeto_nulo'):
        a=Arena(fail={'falha_direita':(845,'IL_01F2'),'falha_centro':(845,'IL_020A')}.get(mode))
        for k in range(28,53):a.mem[1024+k]=1+k%20
        a.mem[1072:1074]=bytes([center,right]);initial=bytes(a.mem)
        a.run(844);assert (a.run(794),a.run(792))==(center,right)
        if mode!='controle':
            a.run(395,{'0x040001D5':None if mode=='objeto_nulo' else a.obj})
            a.run(844)
            if mode=='salvar_duas_vezes':
                a.run(395,{'0x040001D5':a.obj});a.run(844)
        result=(a.run(794),a.run(792))
        assert result=={'salvar':(right,center),'falha_direita':(center,center),'falha_centro':(right,right)}.get(mode,(center,right))
        assert initial[:1072]==a.mem[:1072] and initial[1074:]==a.mem[1074:]
        cases.append([mode,center,right,*result,len(a.trace),sum(t[-1] for t in a.trace)])
emit('posicoes_simuladas','cenario MAC_inicial MAD_inicial MAC_final MAD_final chamadas bytes_transferidos',cases)
print('Chamadas posteriores',sum(r[9]>0 for r in rows))
extra=[]
for profile,count in [(0,15),(1,10),(2,21)]:
    a=Arena(profile);a.run(1233)
    extra.append(['C02',1233,'tipo '+str(profile),'gravações diretas',count,len(a.trace)])
for flag,k in [(True,6),(False,4)]:
    a=Arena(markers=flag);a.run(749)
    extra.append(['H01',749,'marcadores do editor '+str(flag),'gravações diretas',k,len(a.trace)])
for n,k,id_ in [(1023,72,'B04'),(327,26,'L03'),(327,28,'L04')]:
    a=Arena();w=4 if n==1023 else 2
    a.mem[1024+k:1024+k+w]=(356).to_bytes(w,'little');a.run(n)
    extra.append([id_,n,'inicial 356, enviado 17','inteiro após escrita em +'+str(k),273,int.from_bytes(a.mem[1024+k:1024+k+w],'little')])
a=Arena();a.run(749)
for z in read('operacoes/divergencias'):
    if z['build']=='52395' and z['escrita'].startswith('749/'):
        addr,=[t[2] for t in a.trace if t[1]==z['escrita'].split('/')[1]]
        extra.append(['P02',749,z['campo'],'desvio relativo à leitura estática',236,addr-1024-int(z['origem'][2:])])
assert len(extra)==12 and all(x[-2]==x[-1] for x in extra)
emit('complementos_simulados','id rid caso medida previsto obtido',extra)
evidence={x[0]:'complementos_simulados.csv' for x in extra}
evidence.update(P07='posicoes_simuladas.csv',M03='falhas_simuladas.csv')
queue=[[x['id'],x['gravidade'],x['entidade'],x['evidencia'],evidence.get(x['id'],''),x['cenario'],x['teste_dinamico']] for x in read('encerramento/pendencias') if x['build']=='52395']
assert len(queue)==82 and sum(bool(x[4]) for x in queue)==8
emit('fila_52395','id gravidade entidade fonte_estatica ensaio_isolado teste_proposto homologacao_em_partida',queue)
