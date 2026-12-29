"""Exporta vizinhanças de chamadas ou blocos de um MethodDef em DOT."""
import argparse
import csv
import json
from pathlib import Path
import subprocess


def rows(name):
    with Path('cil',name+'.csv').open(encoding='utf8',newline='') as f:
        return list(csv.DictReader(f))


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('token',help='Token hexadecimal, RID decimal ou todos')
parser.add_argument('--fluxo',action='store_true',help='Mostrar blocos e regiões de exceção')
parser.add_argument('--svg',help='Arquivo de saída (requer Graphviz dot)')
args = parser.parse_args()
methods = {r['metodo']:r for r in rows('matriz')}
focus = args.token
if focus!='todos':
    n = int(focus,0)
    focus = f'0x{n if n>0xffffff else n+0x06000000:08X}'
    if focus not in methods:
        parser.error('MethodDef inexistente')
elif args.fluxo or args.svg:
    parser.error('Escolha um método para gerar uma vista legível.')
quote = lambda text: json.dumps(text,ensure_ascii=False)
graph = ['digraph G {','graph [rankdir=LR,bgcolor="#f8fafc",pad=.25,nodesep=.25];',
         'node [shape=box,style="rounded,filled",fontname="DejaVu Sans",fontsize=10,color="#94a3b8"];',
         'edge [fontname="DejaVu Sans",fontsize=9,color="#334155"];']


def node(k,label,color):
    graph.append(f'n{k} [label={quote(label)},fillcolor="{color}"];')


def edge(a,b,label,dashed=False):
    style = ',style=dashed,color="#b45309"' if dashed else ''
    graph.append(f'n{a} -> n{b} [label={quote(label)}{style}];')


if args.fluxo:
    if methods[focus]['classe']!='CIL':
        parser.error('Método sem corpo CIL.')
    regions = {r['ordem']:r for r in rows('excecoes') if r['metodo']==focus}
    for r in rows('blocos'):
        if r['metodo']!=focus:
            continue
        a = r['inicio']
        op = r['opcode']
        node(a,a+' – '+r['ultima']+'\n'+op,'#dcfce7' if op=='ret' else '#e0f2fe')
        targets = r['sucessores'].split()
        for i,b in enumerate(targets):
            label = ''
            if op=='switch':
                label = 'padrão' if i==len(targets)-1 else str(i)
            elif len(targets)==2 and op!='endfinally':
                label = 'salto' if i==0 else 'segue'
            edge(a,b,label)
        for idx in r['clausulas_try'].split():
            region = regions[idx]
            edge(a,region['handler_inicio'],region['tipo']+' '+idx,True)
else:
    names = {r['token']:r['nome'] for r in rows('tokens')}
    names.update({k:r['nome'] for k,r in methods.items()})
    nodes = set(methods) if focus=='todos' else {focus}
    for r in rows('chamadas'):
        a,b = r['origem'],r['destino']
        if focus!='todos' and focus not in (a,b):
            continue
        nodes.update((a,b))
        edge(a,b,r['opcode']+' × '+r['quantidade'],r['opcode']=='ldftn')
    for k in sorted(nodes):
        parts = names[k].split('::')
        title = parts[0].split('.')[-1]+'::'+parts[-1]
        node(k,k+'\n'+title,'#bae6fd' if k==focus else '#ffffff' if k in methods else '#dcfce7')
graph.append('}')
result = '\n'.join(graph)+'\n'
if args.svg:
    subprocess.run(['dot','-Tsvg','-o',args.svg],input=result.encode(),check=True)
else:
    import sys
    sys.stdout.buffer.write(result.encode())
