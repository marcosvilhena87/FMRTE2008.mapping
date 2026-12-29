# Fase 11.3 — Cobertura comportamental das instruções CIL

As 76.520 instruções dos 1.375 corpos receberam classe semântica, efeito sobre a pilha, bloco e fontes imediatas. Nenhuma ficou sem caminho no modelo intraprocedural conservador. A auditoria encontrou uma limitação comum às gravações. Os 262 locais que chamam os auxiliares de escrita descartam o número de bytes retornado.

A fonte é o [executável original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Foi reutilizado apenas o [leitor e suas dependências](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools). A reextração reproduziu os 40 arquivos da análise CIL original, incluindo operandos, símbolos, assinaturas, cláusulas e listagens. Os [46 métodos externos ou de runtime](../cil/sem_corpo.csv) não têm fluxo CIL próprio.

## Consulta por instrução

A chave é RID decimal do MethodDef mais IL hexadecimal relativo ao corpo. Use os limites completos do [índice](indice_instrucoes.csv), pois um método pode atravessar dois arquivos. Os tokens dos operandos remetem ao [catálogo de símbolos](../cil/tokens.csv). Para o nome do método, pico da pilha e limites, consulte [métodos](metodos.csv).

| Arquivo | RID e IL inicial | RID e IL final |
|---|---|---|
| [instrucoes_01.csv](instrucoes_01.csv) | 1/0000 | 184/0187 |
| [instrucoes_02.csv](instrucoes_02.csv) | 184/018C | 238/05A3 |
| [instrucoes_03.csv](instrucoes_03.csv) | 238/05A8 | 356/00E6 |
| [instrucoes_04.csv](instrucoes_04.csv) | 356/00E7 | 407/001C |
| [instrucoes_05.csv](instrucoes_05.csv) | 407/001E | 561/02AA |
| [instrucoes_06.csv](instrucoes_06.csv) | 561/02AC | 853/0001 |
| [instrucoes_07.csv](instrucoes_07.csv) | 853/0002 | 1112/37F3 |
| [instrucoes_08.csv](instrucoes_08.csv) | 1112/37F4 | 1173/02F4 |
| [instrucoes_09.csv](instrucoes_09.csv) | 1173/02F9 | 1421/0006 |

Cada linha informa opcode, operando original, classe, início de bloco, altura de entrada, quantidades retiradas e produzidas, altura de saída e fontes. O [catálogo de 107 opcodes](opcodes.csv) detalha as regras das [38 classes](semantica.csv). Os 39.223 usos de tokens foram confrontados com as frequências e nomes resolvidos. Também se conferiram os índices de argumentos e variáveis locais, a associação dos prefixos e os destinos de salto.

As fontes são posições IL dos produtores imediatos, da base ao topo dos operandos consumidos. Um espaço separa posições na pilha. A barra vertical marca alternativas no mesmo espaço. EX seguido de número identifica o objeto entregue ao catch. dup consome uma posição e produz duas com a mesma origem imediata. Um ldloc é o produtor imediato, sem inferir automaticamente o último stloc em todos os caminhos.

## Pilha e grafo

O [auditor](../tools/auditar_pilha.py) começa cada método com pilha vazia. A fila propaga uma sequência de conjuntos de produtores até estabilizar. A junção exige alturas iguais e reúne produtores por posição. As assinaturas definem os parâmetros, o receptor, o retorno e o comportamento especial de newobj. Na execução com a imagem, as aridades e os retornos foram comparados com o leitor binário, inclusive a instanciação MethodSpec. A unidade é uma posição da pilha, independentemente da largura do valor.

| Verificação | Resultado |
|---|---:|
| [Blocos](blocos.csv) / arestas normais únicas por origem | 4.130 / 3.759 |
| Pares de bloco protegido e cláusula candidata | 468 |
| Métodos no limite MaxStack / abaixo dele | 451 / 924 |
| Maior altura calculada | 8 |
| Consumo insuficiente, conflito de altura ou excesso sobre MaxStack | 0 |
| [Instruções sem caminho](sem_caminho.csv) | 0 |

O pico de oito ocorre nos RIDs 212, 238, 266, 397, 477, 478 e 479. O conjunto de origens na pilha apresentou alternativas em duas instruções consumidoras.

| Local | Percurso conferido |
|---|---|
| 110/0BF8 | TreeNodeCollection.Add usa o nome da liga duplicado em 0BEF ou a cadeia vazia de 0BF3 quando o nome é nulo. |
| 1161/00D2 | Control.set_Text em txtNationID recebe NationName por 00C9 ou a cadeia vazia de 00CD. O nome do controle não identifica com segurança o dado exibido. |

São alternativas de produtores na pilha. As demais junções podem ocorrer com pilha vazia ou com produtores idênticos. Esta análise não equivale à verificação integral de tipos do CLR.

### Exceções

Os [54 registros](excecoes.csv) estão em 47 métodos. Há 31 catch, sendo 20 System.Exception, nove System.Object, um TargetParameterCountException e um MissingMethodException. Há 23 finally. Os intervalos de try e handler têm limite exclusivo. A última instrução na tabela de blocos é inclusiva.

Dos [96 leave](../cil/saidas.csv), 23 atravessam finally. O auditor reconstitui a ordem do mais interno ao externo, limpa a pilha e distingue a continuação de cada leave da entrada excepcional. Um catch recebe um objeto e um finally começa vazio. endfinally em desenrolamento excepcional não ganha uma continuação normal arbitrária. A tabela de blocos agrega as possíveis retomadas normais por origem.

Um bloco protegido alcançável habilita conservadoramente os handlers candidatos. O modelo não decide o tipo real de cada exceção nem a viabilidade de cada predicado. Cada método tem entrada própria. Assim, zero instruções sem caminho não prova que todos os métodos sejam chamados a partir de Main ou que todos os ramos possam ocorrer no jogo.

## Chamadas e despacho

Os arquivos [01](chamadas_01.csv), [02](chamadas_02.csv) e [03](chamadas_03.csv) contêm 19.940 pontos de chamada ou construção e 738 cargas de endereço de método. O [índice](indice_chamadas.csv) permite localizar uma posição. O executável não usa calli nem ldvirtftn.

| Opcode | Locais | Critério |
|---|---:|---|
| call | 4.615 | 4.614 destinos diretos e um Control.Invoke, separado pelo efeito indireto |
| callvirt | 11.660 | 10.858 referências externas, 730 destinos internos fixos, 40 despachos virtuais internos e 32 Invoke de delegados |
| newobj | 3.665 | Construtores |
| ldftn | 738 | Endereços utilizados para construir delegados |

A [matriz de despacho](despacho.csv) conserva o destino declarado e as alternativas internas. Para métodos virtuais, procura redefinições na hierarquia com nome e assinatura binária compatíveis, virtual e sem newslot. O corpo declarado permanece possível. O receptor real depende da instância. Um callvirt contra referência externa não demonstra, sozinho, polimorfismo efetivo.

Os 40 pontos virtuais internos incluem 14 load, 13 loadLang, dois save, seis loadContract e cinco saveContract. O par Contract e LoanContract ilustra a diferença entre destino declarado e redefinição possível. Para 131/003A, a [matriz de páginas](../interface/auditoria/rotas.csv) restringe o conjunto conforme o controle ativo.

Os [738 ldftn](delegados.csv) apontam para 207 destinos distintos e são seguidos por construção de delegado. Há 731 inscrições imediatas, seis construções de Thread e um delegado local em 136 para Control.Invoke. As 731 incluem as 715 da interface e 16 outros locais. Essas quantidades não medem disparos.

**Lacuna de resolução.** Para cada Invoke de delegado interno foram coletados alvos construídos com o mesmo tipo. As 13 invocações de IrregularMemoryScan não têm alvo desse tipo localizado. São seis de progresso, quatro de cancelamento e três de conclusão. Nenhuma inscrição direta correspondente foi encontrada. Isso não comprova que tenham sido executadas ou que tenham produzido falha. Os demais conjuntos são candidatos por tipo, sem garantia de inscrição vigente.

## Efeitos e descartes

[Efeitos por método](efeitos.csv) separa as contagens locais. A [propagação](propagacao.csv) acumula possibilidades por ponto fixo nos destinos internos e candidatos de despacho. A análise mantém as chamadas de biblioteca opacas. Uma inscrição não cria por si uma aresta de execução para o callback. O resultado admite destinos a mais por polimorfismo e pode omitir efeitos mediados pelo ambiente, reflexão, threads e eventos externos.

| Operação | Locais |
|---|---:|
| Escrita em campo | 2.549 |
| Escrita em elemento de vetor | 157 |
| Escrita indireta por endereço | 65 |
| Inicialização via initobj | 1 |
| Atribuição a argumento ou local | 28 / 1.529 |
| throw explícito | 12 |

Há [926 pop](descartes.csv). Em 911 o produtor imediato é call ou callvirt, em nove é uma entrada de catch e em seis é outra operação. Descartar um retorno não elimina os efeitos da chamada. Três sequências merecem verificação antes da modernização.

* 326/00AC–00B1 carrega OffsetStandingTotalPts e descarta o offset. Essa sequência isolada não lê a pontuação da equipe.
* 548/0166–016D obtém SelectedIndex e empilha 5. Ambos são descartados sem comparação nesse trecho.
* 1176/003C–0043 descarta a variável local e OffsetPlayerStaff. A comparação seguinte usa OffsetStaff. Essa evidência é específica de listAllStaffIds.

### Gravação e confirmação

Em [262 locais de 16 métodos](gravacoes.csv), o único consumidor do retorno de cada auxiliar é pop.

| RID | Auxiliar | Locais |
|---|---|---:|
| 602 | save64BitsValue | 3 |
| 603 | save32BitsValue | 33 |
| 604 | save16BitsValue | 51 |
| 605 | saveByteValue | 175 |

A API nativa 1418 retorna um código e recebe por referência a quantidade escrita. Em 1412/0014 e 1413/0012, pop descarta o código. Os dois métodos ainda repassam a contagem por endereço. Os auxiliares 602–605 devolvem essa contagem, descartada nos 262 pontos. O fecho encontra 46 corpos com caminho modelado até WriteProcessMemory. Nenhuma dessas contagens mede êxito ou número de escritas em execução. A [mensagem saved](../interface/auditoria/README.md) não serve como confirmação de persistência.

## Reprodução

Na raiz, use Python sem otimização. O primeiro comando compara as matrizes com as listagens locais. O segundo acrescenta a reextração temporária, sem modificar as fontes de referência. Substitua os diretórios pelos caminhos locais.

```sh
python tools/auditar_pilha.py
python tools/auditar_pilha.py DIRETORIO_DO_FMRTE DIRETORIO_DO_LEITOR
python tools/verificar_cil.py
python tools/auditar_estrutura.py
```

Use --gerar para atualizar os CSV. A execução original e a repetição sem imagem passaram. Não houve ensaio em Windows ou em partidas das quatro builds. As lacunas foram documentadas para análise futura. Nenhuma mudança foi aplicada ao editor.
