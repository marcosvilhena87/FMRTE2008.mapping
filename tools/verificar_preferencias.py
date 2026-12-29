"""Fase 09. Validação de tabelas e interpretação parcial dos eventos de opções."""
from preferencias import gerar,load,rows,out,Path,sys,token
from collections import Counter
from tempfile import TemporaryDirectory

def dialog(code,config,controls,ok):
    stack=[]
    pc=0
    saved=[]
    while pc<len(code):
        i,o,a,s=code[pc]
        pc+=1
        key=s.split('::')[-1]
        if o=='ldsfld':
            assert key=='_Conf'
            stack.append(config)
        elif o=='ldarg.0':stack.append(controls)
        elif o=='ldfld':stack.append(stack.pop()[key])
        elif o=='unbox.any':assert key=='FM_Editor.GameCurrencies'
        elif o=='ldelem.ref':
            j=stack.pop()
            if j<0:raise IndexError(i)
            stack.append(stack.pop()[j])
        elif o.startswith('ldc.i4.'):stack.append(int(o[-1]))
        elif o in ('br.s','bne.un.s'):
            if o=='br.s' or stack.pop()!=stack.pop():
                pc=next(j for j,t in enumerate(code) if t[0]==a)
        elif o in ('call','callvirt'):
            if key.startswith('set_'):
                v=stack.pop()
                stack.pop()[key[4:]]=v
            elif a==token(639):
                saved.append(dict(config))
                stack.append(ok)
            else:assert key in ('get_SelectedItem','get_SelectedIndex','get_Checked')
        elif o=='pop':stack.pop()
        elif o=='ret':
            assert not stack
            return saved
        else:raise AssertionError((i,o))

def check(original=None):
    def table(n):return list(rows('preferencias/'+n))
    m,c=load()
    with TemporaryDirectory() as tmp:
        gerar(Path(tmp),original)
        for p in Path(tmp).glob('*.csv'):
            assert p.read_bytes()==(out/p.name).read_bytes(),p
        if original:assert set(Path(tmp).glob('*.csv'))=={Path(tmp)/p.name for p in out.glob('*.csv')}
    assert len(table('metodos'))==348
    assert sum(int(x['instrucoes']) for x in table('metodos'))==18653
    assert len(table('idiomas'))==550
    assert Counter(t['presente'] for t in table('idiomas'))=={'ambos':540,'PT':4,'EN':6}
    literal=[x['chave'] for x in table('consultas') if x['chave']!='Control.Name']
    assert len(literal)==360 and len(set(literal))==292
    for lang,missing in [('EN',{'6019'}),('PT',set())]:
        assert set(literal)-{x['chave'] for x in table('idiomas') if int(x['indice'+lang])}==missing
    assert [x['valor'] for x in table('constantes')]==['0','1','0','1','2']
    for r in (87,222,268,624,1163):
        assert not any(a==token(r) for code in c.values() for i,o,a,s in code)
    assert [s.split('::')[-1] for i,o,a,s in c[442] if o in ('call','callvirt')]==['Exists','Delete','Exists','WriteString','Write','Close']
    assert [a for i,o,a,s in c[168] if a.startswith('0x06')]==[token(n) for n in (64,114,115)]
    assert [t[1] for t in c[66] if 'IL_0108'<=t[0]<='IL_010C']==['ldlen','conv.i4','ldc.i4.1','sub','blt.s']
    for currency in range(3):
        for lang in (0,1):
            for scale in (0,1):
                for debug in (False,True):
                    for ok in (False,True):
                        control=dict(cmbCurrency=currency,cmbLang=lang,files=['english.xml','portugues.xml'],chkDebug=debug,cmbAttributesVal=scale)
                        cfg={}
                        assert dialog(c[69],cfg,control,ok)==[] and control.pop('DialogResult')==2 and not cfg
                        assert dialog(c[68],cfg,control,ok)==[cfg] and control.pop('DialogResult')==1
                        assert cfg==dict(Currency=currency,LangFile=control['files'][lang],Debug=debug,AttributesRangeMultiplier=1 if scale else 5)
    cfg={}
    control['cmbLang']=-1
    try:dialog(c[68],cfg,control,True)
    except IndexError as e:assert str(e)=='IL_0030' and cfg=={'Currency':2}
    else:raise AssertionError('índice negativo')
    money=table('moedas')
    assert len(money)==56 and Counter(x['rid'] for x in money if x['resultado']=='reaplica')=={'281':12}
    rates=[float(t[2]) for t in c[1101] if t[1]=='ldc.r8']
    assert rates==[1.45,1.93]
    for j,rate in enumerate(rates):
        for n,op in [(1093+j,'mul'),(1095+j,'div')]:
            assert c[n][3][1]==op and c[n][-3][3]=='System.Math::Round'
        shown=round(10000*rate)
        assert round(shown/rate)==10000 and round(shown*rate)==[21025,37249][j]
    assert Counter((x['operador'],x['conversao']) for x in table('escalas'))=={('div','conv.u1'):69,('mul','conv.u1'):69}
    for r in [*range(846,954,2),1260,*range(1286,1314,2)]:
        assert next(a for i,o,a,s in c[r] if o=='ldfld')==next(a for i,o,a,s in c[r+1] if o=='stfld'),r
        for scale in (1,5):
            assert sum(((v//scale)*scale)&255!=v for v in range(256))==(0 if scale==1 else 204)
    print('Fase 09 OK')
if __name__=='__main__':check(sys.argv[1:3] or None)
