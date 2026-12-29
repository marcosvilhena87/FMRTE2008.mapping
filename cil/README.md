# Fase 00.4 — Desassemblagem e rastreabilidade do FMRTE 2008

A [matriz por método](matriz.csv) cobre os 1.421 MethodDef da imagem original. Os 1.375 corpos contêm 251.227 bytes de código e 76.520 instruções de 107 opcodes distintos. Os [46 métodos sem corpo](sem_corpo.csv) incluem 40 métodos de delegados fornecidos pelo runtime e seis importações nativas. As contagens medem ocorrências no arquivo, independentemente da frequência de execução.

## Como investigar um método

1. Procure o nome ou token em [matriz.csv](matriz.csv). A coluna arquivo identifica uma das [29 listagens](listagens), agrupadas por intervalos de 50 RIDs decimais. Pesquise o token no cabeçalho iniciado por duas barras. Os offsets IL são hexadecimais e relativos ao início do código do método.
2. Consulte [vinculos.csv](vinculos.csv) para identificar acessores, chamadores, referências por ponteiro de função, alvos, dependências transitivas, ciclos e campos consumidos ou produzidos. Use o token para distinguir sobrecargas.
3. Cruze [chamadas.csv](chamadas.csv) e [acessos.csv](acessos.csv) com a instrução e o bloco de origem. Cada linha agrupa todas as posições de uma combinação de origem, opcode e alvo. A [tabela de símbolos](tokens.csv) inclui assinatura ou nome, pai e usos em operandos. O [histograma](opcodes.csv) descreve as formas de operando.
4. Em [blocos.csv](blocos.csv), siga os sucessores e consulte [excecoes.csv](excecoes.csv) pelo método e número da cláusula. Os destinos de leave antes e depois de finally estão em [saidas.csv](saidas.csv).

## Achado 1 — Ligação do botão de carregamento

Há dois chamadores diretos de ScanFunctions.loadFMProcess (0x06000249). A semelhança entre os nomes dos manipuladores não estabelece qual deles atende ao botão. A inscrição do evento resolve essa questão.

| Evidência | Local | Interpretação |
|---|---|---|
| [frmMain.InitializeComponent](listagens/0051.il) | 0x06000054, IL_1996 a IL_19A7 | Carrega btnLoad, toma o endereço de 0x06000084, cria EventHandler e chama add_Click |
| [btnLoad_Click](listagens/0101.il) | RID 132, IL_0051 | Chama loadFMProcess e compara o resultado com 1, −2, −1 e −3 |
| [button1_Click](listagens/0051.il) | RID 87, IL_0022 | Chama o mesmo método e compara apenas com 1, −2 e −1. Não há chamada direta nem ldftn para o RID 87 nas instruções examinadas |
| [loadFMProcess](listagens/0551.il) | 0x06000249, IL_00B3 a IL_00BA | O catch de System.Object descarta o objeto capturado e devolve −3 |

O RID 132 trata −3 com uma caixa de mensagem em IL_0113. O RID 87 segue para ret sem esse tratamento. A ausência de referências explícitas ao RID 87 não exclui reflexão. O caminho positivo de loadFMProcess seleciona a versão, inicializa contratos e solicita, nessa ordem, equipes, ligas, jogadores e pessoas. Retornar 1 registra o início dessas operações, sem confirmar a conclusão de todas elas.

[Fluxo do RID 87](fluxo87.svg) · [Fluxo do RID 132](fluxo132.svg)

## Achado 2 — Edição individual, coletiva e gravação

Os [setters de Player](listagens/0701.il) não são simétricos. Em ambos, o desvio IL_0006 encerra o método se o campo estiver zerado. O desvio IL_0009 encerra se o argumento for verdadeiro. O único stfld em IL_000D grava zero. Assim, esses setters permitem limpar um indicador existente. Passar true não o ativa.

| Indicador original | Campo | Setter | Evento individual | Ação coletiva |
|---|---|---|---|---|
| IsInjured | 0x040002E0 | 0x060002CE | 0x060001A9 | 0x06000478 |
| IsBaned | 0x040002DF | 0x060002D0 | 0x060001A8 | 0x06000479 |

Os [eventos individuais](listagens/0401.il) passam o estado da caixa ao setter em IL_0011. As [ações coletivas](listagens/1101.il) chamam o setter em IL_0062 e savePlayer em IL_0085. Player.loadPlayer (0x060002EB) também produz os dois valores. Player.savePlayer (0x060002ED) verifica os identificadores nos desvios IL_0025 e IL_004D antes de usar os campos. As chamadas a saveByteValue em IL_0034 e IL_005C são seguidas de pop. O chamador descarta os dois retornos inteiros. A análise estática não confirma persistência em uma partida.

![Chamadas diretas de btnHealAll_Click e referência ao manipulador](coletivo.svg)

## Grafo de chamadas e referências

As 19.940 ocorrências de invocação ou construção correspondem a 4.615 call, 11.660 callvirt e 3.665 newobj. Há 5.179 pares distintos de origem e alvo. A coluna internas conta 3.009 ocorrências cujo operando aponta diretamente a MethodDef deste módulo. O restante usa MemberRef ou MethodSpec. Entradas inclui somente chamadas diretas por token, inclusive construtores. O grafo guarda o alvo declarado de callvirt, sem resolver o despacho em execução.

As 738 ocorrências de ldftn referenciam 207 métodos, dos quais 205 não têm chamador direto. A matriz mantém esses vínculos separados. Um ponteiro por si só não prova inscrição ou execução. Vinte e um métodos pertencem a ciclos no grafo de MethodDef. Dez têm componentes unitários com chamada a si próprios. Os dois componentes restantes são de CustomXmlSerializer, com cinco métodos de leitura e seis de escrita. Alcance interno inclui a própria origem somente quando há caminho de retorno. Ciclos não demonstram recursão infinita.

Foram resolvidos 39.223 operandos de token. As 4.981 linhas do catálogo incluem também pais, assinaturas locais e tipos de captura. UserString usa representação textual escapada. MethodSpec conserva os argumentos na descrição e a assinatura da definição genérica. Para TypeRef cujo pai é AssemblyRef, consulte o [inventário de referências](../inventario/referencias.csv). A representação é textual, sem pretensão de remontar o PE.

## Controle e exceções

Os 4.130 blocos têm 3.759 arestas normais distintas por origem e destino. Limites de blocos e regiões são exclusivos à direita. Para condicionais vem primeiro o destino do salto e depois a continuação. Para os 30 switch, os destinos têm a ordem dos casos, seguidos pelo padrão. Casos repetidos podem compartilhar uma aresta. As 96 saídas leave incluem 23 que atravessam finally. O retorno normal de endfinally agrega os destinos possíveis das saídas protegidas.

Quarenta e sete métodos contêm 54 cláusulas. São 23 finally e 31 catch, dos quais 20 capturam System.Exception, nove System.Object, um TargetParameterCountException e um MissingMethodException. Não há filter nem fault. Em cloneCenter.btnClone_Click (0x0600043D), dois finally aninhados estão dentro de um try com catch de System.Exception. A coluna clausulas_try registra a cobertura por região. O desenho mostra destinos excepcionais potenciais, sem simular seleção do tratador, propagação pela pilha ou caminhos inviáveis.

## Produtores e consumidores

[Dados por campo](dados.csv) reúne os 1.554 FieldDef e dois campos referenciados por MemberRef. Entre os internos, 1.412 possuem leitura e gravação, 25 somente gravação, 18 somente leitura e 99 nenhuma das duas por acesso direto. Ausência de acesso explícito não prova campo sem uso, por exemplo em constantes incorporadas.

Há 11.668 leituras, incluindo sete por MemberRef, 2.549 gravações e duas tomadas de endereço. Os 874 métodos consumidores e 479 produtores podem se sobrepor. A classificação usa ldfld/ldsfld e stfld/stsfld. As duas ldflda aparecem em 0x0600008A, IL_0056 e IL_0077. Operações indiretas, aliases e efeitos de funções chamadas não são atribuídos automaticamente ao campo. A matriz cobre todas as instruções e métodos, com interpretação manual dos casos acima.

## Reprodução e controle

A imagem de referência tem SHA-256 e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07. A extração usa somente o leitor CIL e seus leitores auxiliares da [revisão 30cfda5](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools). Execute na raiz com Python 3.10 ou posterior. A segunda instrução funciona sem o binário e sem o outro repositório. O último comando requer Graphviz.

```sh
python tools/mapa_cil.py caminho/FMRTE.exe caminho/FM2008.mapping
python tools/verificar_cil.py
python tools/grafo_cil.py todos > chamadas.dot
python tools/grafo_cil.py 132 --fluxo --svg fluxo132.svg
```

O [exportador](../tools/grafo_cil.py) aceita RID decimal ou token hexadecimal. Sem --fluxo, exibe vizinhos diretos. Linhas tracejadas indicam ldftn na vista de chamadas ou cobertura excepcional na vista de blocos. Para conferir o controle, o [verificador](../tools/verificar_cil.py) recalcula comprimentos, compara destinos com as listagens, cruza chamadas e acessos, verifica limites de exceção e confronta as gravações com a fase 00.3. Nenhum teste abre o editor ou o jogo.
