"""Reexecuta as verificações anteriores sem regenerar o acervo."""
from pathlib import Path
import subprocess,sys,csv,io
ref,reader,fm=map(Path,sys.argv[1:4])
out=io.StringIO(newline='');w=csv.writer(out,lineterminator='\n')
w.writerow(['programa','entrada','retorno'])
errors=[]
for p in sorted(Path('tools').glob('verificar*.py'))+[Path('tools/cenarios_iniciais.py')]+sorted(Path('tools').glob('auditar_*.py')):
    if p.stem=='auditar_encerramento':continue
    args=[];label='acervo'
    if p.stem.startswith('auditar_') or p.stem in ('verificar_interface','verificar_preferencias','verificar_consolidacao_preferencias'):
        args=[ref,reader];label='editor e leitor'
    if p.stem=='auditar_layouts':args.insert(0,fm);label='52395, editor e leitor'
    if p.stem=='verificar_consolidacao_league':args=[fm];label='52395'
    r=subprocess.run([sys.executable,'-B',p,*args],capture_output=True,text=True)
    w.writerow([p,label,r.returncode])
    if r.returncode:
        print(p,r.stderr[-550:],flush=True);errors.append(p)
if errors:raise SystemExit(str(errors))
dest=Path('encerramento/regressao.csv')
if '--gerar' in sys.argv:dest.write_bytes(out.getvalue().encode())
if dest.read_bytes()!=out.getvalue().encode():raise SystemExit('Manifesto de regressão divergente')
print('OK',len(out.getvalue().splitlines())-1)
