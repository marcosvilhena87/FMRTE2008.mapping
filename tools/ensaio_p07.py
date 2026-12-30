"""Simulação do percurso da página de posições. Serviços substituídos pela arena."""
from ensaio_52395 import Arena,emit,code,read
assert __debug__
bindings={'Left':(802,803,47),'Center':(794,795,48),'Right':(792,793,49)}
for side,(getter,setter,idx) in bindings.items():
    prop='NewPosAtcMid'+side
    b,=[z for z in read('interface/bindings') if z['rid']=='394' and z['membro']==prop]
    assert b['controle']=='txtPlayer'+prop and b['propriedade']=='Text'
    assert any(z['emissor']==b['controle'] and z['handler']=='376' and z['evento']=='Validated' for z in read('interface/eventos'))
    assert code[getter][1][2]==code[setter][2][2]
rows=[]
for scenario,failure in [('normal',None),('falha MAE','IL_01DA'),('falha MAD','IL_01F2'),('falha MAC','IL_020A')]:
    a=Arena(fail=(845,failure));a.mem[1052:1077]=bytes([1]*19+[10,19,10,20,1,1])
    a.run(844)
    def valores():return [a.run(getter) for getter,_,_ in bindings.values()]
    assert valores()==[10,19,10]
    old=bytes(a.mem)
    for (_,setter,_),v in zip(bindings.values(),[13,7,16]):a.run(setter,arg=v)
    assert valores()==[13,7,16] and old==bytes(a.mem)
    a.run(395,{'0x040001D5':a.obj})
    assert len(a.trace)==25 and a.mem[:1071]==old[:1071] and a.mem[1074:]==old[1074:]
    page=valores()
    a.run(844)
    result=valores()
    assert result=={'normal':[13,16,7],'falha MAE':[10,16,7],'falha MAD':[13,19,7],'falha MAC':[13,16,10]}[scenario]
    rows.append([scenario,*page,*result,sum(z[-1] for z in a.trace)])
emit('p07_simulado','cenario objeto_MAE objeto_MAC objeto_MAD releitura_MAE releitura_MAC releitura_MAD bytes',rows)
