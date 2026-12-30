# FMRTE2008.mapping

Este repositório documenta como o editor [FMRTE2008](https://github.com/marcosvilhena87/FMRTE2008) se organiza internamente e como suas rotinas se relacionam. O executável original é a fonte primária. A reconstrução modernizada e os testes em partidas pertencem a projetos separados.

## [Fase 11.9 — Encerramento da investigação estática](encerramento/README.md)

[Conferência independente dos métodos](encerramento/metodos.csv), [integridade da base](encerramento/base.csv) e [pendências por build](encerramento/pendencias.csv).

**Continuação — [Fase 12.1, ensaios isolados e piloto assistido na build 52395](dinamica/README.md)**

[Piloto 12.1.2 — Edição explícita de MAE, MAC e MAD](dinamica/P07.md)

## [Fase 11.8 — Matriz funcional do editor original](funcionalidades/README.md)

[311 pontos funcionais](funcionalidades/matriz.csv), [29 rotas de página](funcionalidades/paginas.csv) e [compatibilidade nas quatro builds](funcionalidades/builds.csv).

## [Fase 11.7 — Catálogo global de inconsistências](inconsistencias/README.md)

[82 achados](inconsistencias/catalogo.csv), [40 relações](inconsistencias/dependencias.csv) e [evidências CIL](inconsistencias/cil.csv).

## [Fase 11.6 — Compatibilidade dos layouts de memória](layouts/README.md)

[725 locais nas quatro builds](layouts/compatibilidade.csv), [320 offsets](layouts/offsets.csv) e [bases do híbrido na 52395](layouts/bases52395.csv).

## [Fase 11.5 — Auditoria transversal de leitura e gravação](operacoes/README.md)

[725 locais CIL](operacoes/locais.csv), [contrapartes](operacoes/pares.csv) e [262 gravações](operacoes/interface.csv) nas quatro builds.

## [Fase 11.4 — Grafo global e alcançabilidade](alcance/README.md)

[Grafo DOT](alcance/global.dot), [1.421 métodos](alcance/metodos.csv) e [225 definições sem caminho identificado](alcance/sem_caminho.csv). O modelo estático parte de Program.Main e diferencia chamadas, eventos, vinculações e reflexão.

## [Fase 11.3 — Fluxo e pilha das 76.520 instruções](cobertura_cil/README.md)

[Índice da matriz individual](cobertura_cil/indice_instrucoes.csv), [1.375 corpos](cobertura_cil/metodos.csv), [despacho](cobertura_cil/despacho.csv) e [retornos das gravações](cobertura_cil/gravacoes.csv). A cobertura é estática e intraprocedural.

## [Fase 11.2 — Auditoria estrutural](estrutura/README.md)

[Matriz de 3.384 registros](estrutura/matriz.csv) com os 100 tipos e seus 3.284 membros. Inclui [acessos aos campos](estrutura/campos.csv), [597 vínculos de acessores](estrutura/acessores.csv) e [triagem de implementações](estrutura/revisao.csv).

## [Fase 11.1 — Auxiliares de Common e cobertura funcional](common/README.md)

[1.421 definições associadas](common/cobertura.csv), incluindo os oito métodos restantes. Os 94 bytes adicionais correspondem a 34 instruções CIL. Comparadores genéricos, nacionalidades e estados contratuais.

## [Fase 10.1 — Auditoria consolidada da interface](interface/auditoria/README.md)

Conferência das 715 inscrições, 17 destinos vazios, 29 rotas de salvamento, histórico, descarte, concorrência e encerramento.

## [Fase 10 — Interface gráfica e ciclo de vida](interface/README.md)

[Janela principal](interface/janela.svg), [715 inscrições em eventos](interface/eventos.csv) e [29 rotas](interface/paginas.csv) com os métodos de carga e salvamento. Inclui histórico, diálogos, controles personalizados, bandeja e encerramento.

## [Fase 09.1 — Consolidação das preferências](preferencias/consolidacao/README.md)

A auditoria liga as 550 chaves aos usos, verifica 69 pares de acessores e separa dez reconversões com caminho de escrita de duas restritas ao objeto. A [matriz de persistência](preferencias/consolidacao/persistencia.csv) compara dez cenários simulados.

## [Fase 09 — Configurações, idiomas e preferências globais](preferencias/README.md)

A auditoria reúne 348 métodos, 550 [chaves de idioma](preferencias/idiomas.csv) e 56 [conversões monetárias](preferencias/moedas.csv). Segue a configuração desde o XML até a confirmação, o cancelamento e a recarga.

## [Fase 08.1 — Consolidação de League e Standing](league/consolidacao/README.md)

A auditoria distingue as contagens de fases, equipes e alocação, rastreia seis configurações brasileiras e compara onze chaves de classificação. A [matriz de larguras](league/consolidacao/larguras.csv) separa a evidência da 52395 dos demais perfis.

## [Fase 08 — League, Leagues, Standing e Standings](league/README.md)

A [matriz funcional](league/funcional.csv) e as [164 operações por perfil e integração](league/operacoes.csv) cobrem os quatro perfis. A análise nativa da 52395 mostra como o jogo compara equipes e por que os gols podem divergir da grade do editor.

## [Fase 07.1 — Consolidação de Nation e Nations](nation/consolidacao/README.md)

A [matriz consolidada](nation/consolidacao/funcional.csv) reúne 448 acessos únicos. Os [descritores das tabelas](nation/consolidacao/rtti.csv) confirmam a referência ao continente em N+200 na 52395.

## [Fase 07 — Nation e Nations](nation/README.md)

A [matriz funcional](nation/funcional.csv) relaciona os campos nacionais à interface e ao CIL das quatro builds. A análise separa país, seleção e continente e documenta a [segunda carga da aba de elenco](nation/elenco.csv).

## [Fase 06.1 — Consolidação de Club e Team](club/consolidacao/README.md)

A [matriz funcional](club/consolidacao/funcional.csv) reúne 472 acessos. A análise da 52395 identifica reservas, Sub-18 e a largura nativa do percentual financeiro.

## [Fase 06 — Club e Team](club/README.md)

A [matriz de operações](club/operacoes.csv) distingue clube, equipe, estádio, finanças e filiações nos quatro perfis. A [hierarquia nativa](club/heranca.csv) identifica as classes da 52395. O relatório registra as divergências de salvamento e composição dos elencos.

## [Fase 05.1 — Consolidação da comissão técnica](coach/consolidacao/README.md)

Os [acessores nativos da 52395](coach/consolidacao/nativo.csv) confirmam o desvio de oito bytes em cinco leituras do híbrido. A [matriz funcional](coach/consolidacao/funcional.csv) cobre os três subtipos nas quatro builds.

## [Fase 05 — Coach e comissão técnica](coach/README.md)

O [inventário de Persons, Coach e CoachAttributes](coach/inventario.csv) e a [auditoria das operações](coach/auditoria.csv) comparam técnicos, jogadores-técnicos e treinadores humanos nas quatro builds. A [hierarquia nativa](coach/heranca.csv) corresponde à imagem 52395.

## [Fase 04.13 — Consolidação de Player](player/consolidacao/README.md)

A [matriz funcional](player/consolidacao/funcional.csv) cruza jogadores comuns e híbridos nas quatro builds. Consulte os [campos](player/consolidacao/campos.csv), a [cobertura CIL](player/consolidacao/cobertura.csv) e os [achados](player/consolidacao/achados.csv).

## [Fase 04.12 — Operações coletivas e clonagem](player/coletivas/README.md)

A [matriz de gravações](player/coletivas/gravacoes.csv) identifica os campos reenviados por cada botão, as [15 exclusões](player/coletivas/exclusoes.csv) e os endereços da origem e do destino nos quatro perfis.

## [Fase 04.11 — Jogadores-técnicos](player/hibridos/README.md)

A [hierarquia nativa de 52395](player/hibridos/heranca.csv) explica as bases de Player e Coach. A [auditoria](player/hibridos/auditoria.csv) e os [pares de leitura e escrita](player/hibridos/pares.csv) comparam os quatro perfis.

## [Fase 04.10 — Identidade e nomes](player/identidade/README.md)

A [auditoria dos quatro perfis](player/identidade/auditoria.csv) compara os destinos de Player e Coach. A [evidência nativa de 52395](player/identidade/nativo.csv) identifica as bases de pessoa e as classes de nomes.

## [Fase 04.9 — Lesões e suspensões](player/lesoes/README.md)

A [comparação nativa da build 52395](player/lesoes/nativo.csv) documenta a diferença de 16 bytes nos dois marcadores. A [auditoria dos quatro perfis](player/lesoes/auditoria.csv) acompanha a leitura e a gravação individual e coletiva.

## [Fase 04.8 — Relations e Relation](player/relacoes/README.md)

O [catálogo de tipos](player/relacoes/tipos.csv) e a [matriz de conversões](player/relacoes/conversoes.csv) mostram quais códigos mudam ao salvar. A [auditoria das quatro builds](player/relacoes/auditoria.csv) cobre cabeçalhos, registros e gravações.

## [Fase 04.7 — LoanContract](player/emprestimo/README.md)

A [identificação nativa na build 52395](player/emprestimo/rtti.csv) explica a constante 22335388. A [auditoria](player/emprestimo/auditoria.csv) acompanha os ponteiros, as leituras e as gravações de empréstimo nos quatro perfis do editor.

## [Fase 04.6 — Contract](player/contrato/README.md)

A [estrutura contratual](player/contrato/estrutura.csv) e a [auditoria por build e caminho](player/contrato/auditoria.csv) distinguem o contrato principal do empréstimo. O relatório acompanha salários, datas, bonificações e o salvamento da comissão técnica.

## [Fase 04.5 — Preferred Moves](player/movimentos/README.md)

O [catálogo dos 64 bits](player/movimentos/bits.csv) distingue os 48 movimentos visíveis dos 16 bits superiores. A [auditoria das quatro builds](player/movimentos/auditoria.csv) acompanha as conversões, a seleção coletiva e as [nove predefinições](player/movimentos/presets.csv).

## [Fase 04.4 — Personality](player/personalidade/README.md)

O [mapa dos oito atributos](player/personalidade/mapa.csv) e a [auditoria das cinco rotas nas quatro builds](player/personalidade/auditoria.csv) acompanham a análise de Player, Coach e da reutilização da origem na clonagem.

## [Fase 04.3 — Positions](player/posicoes/README.md)

O [mapa dos 25 campos](player/posicoes/mapa.csv) e a [auditoria das quatro builds](player/posicoes/auditoria.csv) localizam a inversão de MAC e MAD em savePositions. A análise cobre os [15 atalhos](player/posicoes/botoes.csv) e os efeitos de salvar com e sem recarga.

## [Fase 04.2 — PlayerAttributes](player/atributos/README.md)

O [mapa dos 54 atributos](player/atributos/mapa.csv) relaciona controles, propriedades e operações de memória. A [auditoria dos dois layouts nas quatro builds](player/atributos/auditoria.csv) acompanha a análise das escalas, predefinições e alterações de CA e PA.

## [Fase 04.1 — PlayerInfo](player/info/README.md)

O [mapa dos dois layouts](player/info/campos.csv) relaciona as 20 propriedades aos controles e aos locais de leitura e gravação. A [auditoria por build](player/info/auditoria.csv) e o [catálogo de movimentos](player/info/movimentos.csv) complementam a análise de idade, moeda e validação.

## [Fase 04 — Player](player/README.md)

A [listagem de Player](player/player.csv) cobre os 33 métodos do tipo original. As matrizes de [leitura e gravação](player/pares.csv), [vínculos de tela](player/vinculos.csv) e [perfis](player/perfis.csv) acompanham os componentes e documentam as divergências mantidas para a modernização.

## [Fase 03 — Pesquisa, indexação e resolução de entidades](pesquisa/README.md)

O [inventário de 327 métodos](pesquisa/metodos.csv) acompanha 18.064 instruções. As matrizes de [diálogos](pesquisa/dialogos.csv), [páginas](pesquisa/paginas.csv) e [perfis](pesquisa/perfis.csv) distinguem índices, ponteiros, modos da interface e marcadores de cada build.

## [Fase 02 — Versões e gerenciamento de memória](memoria/README.md)

A [comparação dos quatro perfis](memoria/comparacao.csv) identifica a origem de cada atribuição. O [inventário dos 320 offsets](memoria/offsets.csv) distingue o caminho principal de seletores alternativos. Consulte também a [rastreabilidade CIL](memoria/instrucoes.csv), os [consumidores de leitura e gravação](memoria/consumidores.csv) e a [auditoria dos recursos](memoria/recursos.csv).

## [Fase 01 — Inicialização e carregamento](inicializacao/README.md)

O [mapa de 230 métodos](inicializacao/metodos.csv) permite seguir a entrada em Program.Main, os [eventos](inicializacao/eventos.csv), os [quatro perfis](inicializacao/perfis.csv) e o ciclo da sessão. O relatório distingue o retorno da tentativa, a contagem das zonas e a disponibilidade da interface. Consulte também as [12.354 instruções rastreadas](inicializacao/instrucoes.csv).

## [Fase 00.4 — Desassemblagem e rastreabilidade CIL](cil/README.md)

A [matriz de 1.421 métodos](cil/matriz.csv) liga as [76.520 instruções](cil/listagens) aos [chamadores e campos](cil/vinculos.csv), [blocos de controle](cil/blocos.csv) e [tratadores de exceção](cil/excecoes.csv). O relatório documenta a ligação do botão de carregamento e a edição individual e coletiva de lesões e suspensões.

## [Fase 00.3 — Arquitetura interna](arquitetura/README.md)

Consulte os [100 tipos classificados](arquitetura/tipos.csv), as sete vistas do diagrama de classes, os [vínculos entre tipos](arquitetura/dependencias.csv) e a [análise de ciclos](arquitetura/README.md#dependências-circulares). Os dados incluem evidências extraídas dos 1.375 corpos CIL.

## Fase 00.1 — Inventário estrutural

[Catálogo de tipos](inventario/tipos.csv) extraído dos metadados CLI de FMRTE.exe sem executar o programa.

- SHA-256 do executável `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`
- Blob Git `2b156045198cc43e6314301a3799ef6d15756a7d`
- 100 registros TypeDef, incluindo `<Module>`, 1.554 Field, 1.421 MethodDef e 301 Property. O CSV distribui campos e métodos por tipo. A associação de propriedades e a hierarquia dos tipos aninhados ainda estão pendentes.

Cada linha identifica o tipo pelo token hexadecimal. Os nomes e namespaces vêm dos metadados. As colunas de início contêm o RID decimal da primeira linha da tabela correspondente, em base 1. A quantidade é a diferença entre inícios consecutivos. Para o último tipo, usa-se o tamanho da tabela mais um. Início vazio indica quantidade zero.

Por exemplo, `FMRTE.GameClasses.Player` (0x0200002F) declara os campos 725–744 e os métodos 717–749. Esses números identificam registros do editor, não endereços da memória do jogo.

## Uso seletivo do FM2008.mapping

Incorporar uma descoberta somente quando ela esclarecer uma questão específica do editor. Registrar a fonte, o símbolo original, a evidência e o limite da conclusão. Distinguir observação direta, inferência e hipótese pendente. Em caso de divergência, preservar o resultado do binário e documentar a diferença.

A [Fase 14.4](https://github.com/marcosvilhena87/FM2008.mapping/blob/main/docs/fase14-4.md) registra o mesmo SHA-256. Seus 1.375 corpos CIL percorridos e 320 campos com prefixo Offset são referências para análise posterior. A contagem de corpos percorridos não equivale à contagem de definições MethodDef.

Consultar a [matriz de 59 cenários](https://github.com/marcosvilhena87/FM2008.mapping/blob/main/docs/auditoria-fase14-1.csv) apenas para localizar rotinas relevantes. Confirmar cada relação nos metadados ou nas instruções CIL antes de atribuir comportamento ao original. Classes auxiliares modernas e resultados de simulações não comprovam a estrutura original.

## Fase 00.2 — Inventário integral dos metadados

Foram extraídas 3.384 definições das cinco tabelas solicitadas. Cada token identifica uma linha dentro deste módulo. Os catálogos preservam nomes, inclusive grafias incomuns. Não há tradução de nomes nem inferência de classes da reconstrução.

| Catálogo | Linhas | Conteúdo |
| --- | ---: | --- |
| [Tipos](inventario/definicoes.csv) | 100 | Nome qualificado, tipo externo ou interno de base, visibilidade e titular de tipo aninhado |
| [Campos](inventario/campos.csv) | 1.554 | Tipo, acesso e modificadores |
| [Métodos](inventario/metodos.csv) | 1.421 | Retorno, parâmetros, convenção de instância, RVA e flags de implementação |
| [Propriedades](inventario/propriedades.csv) | 301 | Tipo, índices e acessos individuais de get e set |
| [Eventos](inventario/eventos.csv) | 8 | Tipo do delegado e tokens de add e remove |
| [Parâmetros](inventario/parametros.csv) | 1.280 | Token Param, posição, nome e flags, com posição zero reservada ao retorno |
| [Genéricos](inventario/genericos.csv) | 4 | Índice e titular de GenericParam |
| [Referências](inventario/referencias.csv) | 287 | 264 TypeRef com escopo, 18 TypeSpec com blob e 5 AssemblyRef com versão |
| [Importações](inventario/importacoes.csv) | 6 | Vínculos ImplMap com módulo e símbolo nativo |
| [Relações](inventario/relacoes.csv) | 5.314 | Pares dirigidos de tokens por categoria, sem duplicar ocorrências idênticas |

### Como interpretar

O token começa pelo número da tabela e termina com o RID hexadecimal de seis dígitos. O campo titular aponta para o tipo declarante. O sinal + separa tipos aninhados. A visibilidade é a declarada, sem aplicar restrições do tipo externo. Flags e implFlags conservam as máscaras originais. A coluna blob contém o conteúdo hexadecimal da assinatura CLI sem o prefixo de tamanho. Eventos usam EventType, e tipos usam Extends, sem blob próprio de assinatura. O texto das assinaturas usa nomes CLI, com & para referência e ! para parâmetro genérico de tipo. As assinaturas das propriedades exibem os parâmetros de índice entre parênteses, mesmo quando vazios.

As relações incluem 3.284 declarações de membros, 99 bases, 27 aninhamentos, 5 implementações de interface, 4 parâmetros genéricos, 597 associações de acessores e 1.298 referências distintas de tipo por origem. Primitivos são representados na assinatura. A relação tipo agrega referências da assinatura, sem indicar posição ou multiplicidade. Os tokens dos parâmetros e das importações estão nos respectivos catálogos. Estes vínculos não representam chamadas entre métodos.

### Resultados verificados

- Todas as propriedades têm getter. Há 280 com setter e 21 sem setter. Entre as 280 com ambos, 279 têm acesso público e uma tem acesso interno. Cada evento tem add e remove.
- Dos 1.421 métodos, 1.375 têm RVA diferente de zero. Os outros 46 são 40 métodos de runtime e seis importações nativas. Isso explica a diferença numérica em relação à Fase 14.4. A contagem por RVA não verifica o conteúdo das instruções.
- Player (0x0200002F) implementa System.IDisposable (0x01000007). Tem 20 campos, 33 métodos e 14 propriedades. A propriedade IsBaned (0x17000060), com a grafia original, aponta para get_IsBaned (0x060002CF) e set_IsBaned (0x060002D0). A ordem das linhas MethodSemantics não determina a função do acessor.

### Reprodução

Na raiz do repositório, use Python 3.10 ou posterior, sem bibliotecas externas. O extrator aceita exclusivamente o SHA-256 identificado acima e foi escrito para as tabelas e os índices desta imagem. Ele lê bytes sem carregar o programa. O catálogo tipos.csv da fase anterior permanece como controle independente dos intervalos. Execute sem otimização para manter as asserções.

```sh
python tools/inventario.py caminho/FMRTE.exe
python tools/verificar.py
git diff --exit-code -- inventario
```

O verificador também funciona sozinho com os CSVs versionados. A única referência externa necessária do FM2008.mapping foi a comparação do hash e da contagem de corpos da Fase 14.4. Os dados de cada membro vieram do binário. A análise de chamadas, dos valores em execução e da memória do jogo está fora desta etapa.
