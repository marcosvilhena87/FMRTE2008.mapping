# Fase 00.3 — Arquitetura interna do FMRTE 2008

A estrutura de declarações é acíclica entre tipos distintos. O código de implementação cria dois grupos de dependências circulares. O primeiro reúne a interface e utilitários comuns. O segundo conecta a coordenação de leitura às classes que localizam as listas do jogo. Os grupos representam dependências entre tipos. Um caminho entre classes pode envolver métodos diferentes sem formar recursão.

## Diagrama de classes em sete vistas

Os [100 tipos](tipos.csv) conservam seus nomes e titulares originais. Os agrupamentos e os papéis são interpretações baseadas em nomes, membros e vínculos. Não são namespaces ou camadas adicionais. O sufixo hexadecimal nas caixas completa o prefixo 0x020000 do token. Os números contam campos e métodos declarados, incluindo acessores.

| Vista | Tipos principais | Responsabilidade |
|---|---:|---|
| [Aplicação](diagramas/1.svg) | 12 | Inicialização, janelas, recursos e tipos gerados |
| [Controles](diagramas/2.svg) | 20 | Apresentação e edição de entidades |
| [Configuração](diagramas/3.svg) | 7 | Idiomas, opções, moeda e XML |
| [Pessoas](diagramas/4.svg) | 15 | Jogadores, comissão, contratos e relações |
| [Instituições](diagramas/5.svg) | 13 | Ligas, classificação, nações, clubes e equipes |
| [Suporte](diagramas/6.svg) | 6 | Versões, utilitários e comparadores |
| [Memória](diagramas/7.svg) | 27 | Coordenação de leitura, eventos e interoperabilidade |

Caixas azuis indicam tipos aninhados e verdes indicam referências externas. Triângulos apontam para a base em azul ou para a interface em verde tracejado. A linha pontilhada termina no titular do tipo aninhado. Setas marrons indicam campos de instância pelo nome original. O losango cheio marca valor incorporado ou composição provável, e o vazio indica agregação possível. A [classificação por campo](campos.csv) distingue os casos. As vistas repetem destinos compartilhados e omitem System.Object, campos estáticos, autorreferências e chamadas. A [matriz](dependencias.csv) conserva esses dados.

![Classes de pessoas, contratos e relações](diagramas/4.svg)

## Hierarquia e contratos

Das 100 linhas, uma é o pseudotipo de módulo. Há 99 bases, sendo 83 externas e 16 internas. Quinze controles derivam de FMRTE.UserControls.commonUserControl, que por sua vez deriva de System.Windows.Forms.UserControl. LoanContract deriva de Contract. Entre os 27 aninhamentos há dois níveis em ProcessMemoryReader → ProcessMemoryReaderApi → SYSTEM_INFO. Aninhamento indica escopo de declaração e não implica propriedade de instância.

Language e Config implementam IXmlSerializable. Player implementa IDisposable. Common+SortByKeyComparer e Common+SortByValueComparer implementam IComparer sobre KeyValuePair com os dois parâmetros genéricos. São cinco vínculos. A interface IDisposable, isoladamente, não estabelece quais objetos são liberados.

## Composição e agregação

O [inventário de campos](campos.csv) contém 134 pares campo–tipo interno. Os 67 estáticos incluem 61 literais. Entre os demais há 16 valores incorporados, 7 referências em contêineres, 6 delegados, 34 composições prováveis e 4 agregações possíveis. Os demais campos do [catálogo completo](../inventario/campos.csv) usam tipos externos ou primitivos.

- Player.loadPlayer (0x060002EB) cria e armazena PlayerInfo, Personality, Contract, LoanContract, Positions, PlayerAttributes e Relations. Para Information há uma gravação em IL_006F. As sete referências são públicas e substituíveis. A construção local não demonstra exclusividade ou destruição conjunta.
- O controle relation recebe Relation como argumento de load (0x06000229) e guarda a referência em rel em IL_0002. contractsInformation lê referências existentes para currentC e currentL. O controle relations também lê Relations de outro objeto. Estes quatro vínculos têm indícios de compartilhamento.
- A classificação usa a instrução imediatamente anterior à gravação. Para composição exige newobj do tipo esperado em método do titular. Para agregação busca um argumento ou ldfld de outro tipo com a mesma assinatura. [Escritas](escritas.csv) preserva as 2.549 ocorrências stfld e stsfld. Adjacência não resolve caminhos alternativos, aliases ou cargas intermediárias. Os rótulos são inferências locais.

## Dependências circulares

| Projeção | Pares dirigidos distintos | Tamanhos dos componentes com mais de um tipo |
|---|---:|---|
| Campos | 69 | Nenhum |
| Declarações incluindo campos e assinaturas | 109 | Nenhum |
| call, callvirt e newobj | 290 | 19 e 8 |
| Declarações e todos os operandos de tipo e membro analisados | 368 | 19 e 9 |

Cada [linha de ciclos](ciclos.csv) descreve uma aresta dentro de um componente fortemente conexo. O identificador é o menor token do grupo. A coluna reciproco indica retorno direto. Todos os grafos excluem autorreferências e aninhamento lexical. O cálculo usa alcance mútuo e foi conferido com buscas independentes nos dois sentidos.

1. **Interface e utilitários.** O grupo de 19 inclui frmMain, commonUserControl, clickableLabel, Common e os 15 controles derivados. commonUserControl.loadLang chama frmMain.loadControlsStrings em IL_0001. No sentido inverso, frmMain.addStaffDetails referencia commonUserControl.load em IL_0076. Common também contém operações ligadas à apresentação. Isso importa ao tentar testar o domínio separado da janela.
2. **Acesso às listas.** ScanFunctions, Leagues, Contracts, Nations, Players, Clubs, Teams e Persons formam o grupo de oito. ScanFunctions.startLoadingLeagues chama Leagues.getLeaguesListsOffset em IL_0068. Leagues.initLeaguesList chama ScanFunctions.read32BitsValue em IL_0009.
3. **Estado compartilhado.** Na visão completa, RegularMemoryScan entra nesse segundo grupo. ScanFunctions.startLoadingPersons usa add_ScanProgressChanged em IL_003A. RegularMemoryScan.Int32Scaner lê ScanFunctions.memLoadTime em IL_0042. Esse retorno por campo estático explica a diferença entre as projeções.

## Fontes e limites

A [matriz de 2.359 vínculos](dependencias.csv) agrupa origem, destino e categoria. Evidências são tokens de membros ou tipos. [Usos](usos.csv) agrupa método, opcode e destino bruto, com o primeiro local e a contagem. TypeSpec é expandido na matriz para os seus tipos referenciados. Uma referência a um argumento genérico não prova invocação de método desse argumento. O levantamento cobre declarações e operandos explícitos dos 1.375 corpos CIL. Não resolve alvos dinâmicos de reflexão, despacho virtual, execução efetiva, referências exclusivas de variáveis locais ou cláusulas de exceção.

O [catálogo externo](externos.csv) resolve os 264 TypeRef, inclusive escopos aninhados, para mscorlib, System, System.Drawing, System.Windows.Forms e System.Xml. Há 190 destinos TypeRef com origem identificada pela projeção. Campo vazio não demonstra ausência de uso. As [seis importações](../inventario/importacoes.csv) apontam para kernel32.dll com duas grafias preservadas.

A fonte primária é o executável [FMRTE2008](https://github.com/marcosvilhena87/FMRTE2008) identificado pelo SHA-256 da fase anterior. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados apenas o leitor CIL e seus seis módulos de leitura. Nenhum módulo de reconstrução foi incorporado.

## Reprodução

A partir da raiz, com Python 3.10 ou posterior, os CSVs da fase 00.2 e Graphviz dot no PATH, execute os comandos abaixo. O primeiro requer o executável e a raiz da revisão vinculada do FM2008.mapping. O segundo reutiliza usos.csv e escritas.csv. Os verificadores funcionam isoladamente com os arquivos publicados, sem Graphviz. A geometria SVG pode variar por versão e fontes.

```sh
python tools/evidencias.py caminho/FMRTE.exe caminho/FM2008.mapping
python tools/arquitetura.py
python tools/verificar.py
python tools/verificar_arquitetura.py
```
