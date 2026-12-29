# Fase 09.1 — Auditoria das preferências

## Correção de alcance da Fase 09

O RID 281 contém 12 chamadas que voltam a multiplicar valores monetários. **Dez têm caminho de escrita na memória. Duas terminam no campo gerenciado GoalBonus.** A contagem anterior de 12 refere-se à preparação dos valores para os setters. O código do editor permanece intacto.

A [Fase 09](../README.md) identifica as fontes, hashes, métodos e arquivos de instruções. A presente auditoria cruza os mesmos XML e CIL com as matrizes de Player, Coach, Contract e LoanContract. O verificador com imagens reconfere o inventário de 76.520 instruções e os três XML. RID decimal, IL hexadecimal e deslocamentos decimais.

## 1. Traduções

A [matriz de 550 chaves](traducoes.csv) conserva texto, espaços, chaves vazias, referências literais, controles candidatos e criação por setString. A [matriz original](../idiomas.csv) distingue ausência de texto vazio pelos índices. Os marcadores são cumulativos.

|Verificação|Resultado|Interpretação|
|---|---:|---|
|Entradas PT / EN|544 / 546|540 comuns, sem duplicação de chave dentro de cada XML|
|Chaves apenas PT|4|Vazia, 0107, 6019 e btnPlayerTransfer|
|Chaves apenas EN|6|btnClearList, tabPagNations, tabPagPlContract, tabPagPlayers, tabPage1 e tabPage13|
|Consultas literais|360|292 chaves, todas em PT e 291 em EN|
|Valores iguais|189|Incluem abreviações e trechos em inglês no arquivo português|
|Nomes associados a vários controles|32|Reutilização potencial em formulários diferentes|
|Sem referência literal nem nome candidato|28|Não prova ausência de uso indireto|
|Espaços nas extremidades|8|0001, 0004, 0011, 0012, 0035, 1002, 4030 e 4051|
|Contagem diferente de &|2|0007 e btnClearList. O marcador não comprova conflito de tecla|

Em 553/01F1–020D, se o nome corresponde a um espaço, 6019 é aplicado diretamente ao campo da relação. Em inglês 627 devolve vazio. Na consulta dinâmica de 114/0046, um resultado vazio preserva o texto do controle. Há ainda sobrescritas explícitas, como btnClearList em 115/004C. A simples presença de uma chave não garante exibição.

Das 64 entradas 2000–2063, 39 têm texto idêntico nos dois idiomas, incluindo 2004 e 2016. A entrada 2063 continua em inglês no português apesar de uma diferença de apóstrofo. O título label1 de 63/03BD permanece em português no caminho auditado. A comparação automática não certifica a qualidade linguística das 550 entradas.

457/002D e 003F aplicam Trim a escalares. Isso merece atenção em rótulos concatenados como 1002. A confirmação de opções chama 639 para Config. Não foi localizada chamada direta a 624 para regravar os dicionários. Os 80 usos de setString em 222 e 268 também pertencem a métodos sem chamador direto identificado.

## 2. Conversão monetária até a escrita

A [matriz por controle, moeda e build](contratos.csv) liga 279 → getter → conversor → 281 → setter → operação de memória. Os dois salários compartilham os acessores 328/329, mas pertencem a objetos distintos. A chamada virtual 281/0283 segue para 357 em Contract e 281/03F3 para a sobrescrita 364 em LoanContract. Os testes conferem as chamadas a 599 e 603 nas posições das matrizes anteriores.

|Campo|Destino|Leitura|Escrita|
|---|---|---|---|
|Bônus de participação|C+72|356/0015|357/0012|
|Bônus sem sofrer gols|C+80|356/0027|357/002A|
|Bônus por gol|Apenas objeto|350/0001|351/0002|
|Salário contratual|C+16|356/005D|357/0042|
|Preço acordado|L+56|363/0058|364/008A|
|Salário de empréstimo|L+16|363/0046|364/0012|

A busca global pelo token 0x0400018E encontra apenas a inicialização de OffsetGoalBonus em 365/0065 com valor 76. O campo 0x0400017C só é lido e atribuído em 350/351. Não há fundamento para afirmar que o editor altera C+76. Entre 48 combinações, 40 alcançam primitivas de memória e oito ficam no objeto. A execução depende da existência de currentC ou currentL e da conclusão das conversões e validações anteriores.

[Exemplos numéricos](valores.csv) aplicam arredondamento ao inteiro mais próximo, com empate para o par, após cada operação. Para 10.000 GBP, o ramo Euro exibe 14.500 e encaminha 21.025 ao setter. O ramo Dollar exibe 19.300 e encaminha 37.249. O cálculo inverso de comparação restitui 10.000 nos dois casos. Libra não percorre esses conversores. Em 217, 423 e 578 foram identificadas divisões de retorno. Consultar as [56 chamadas](../moedas.csv). A existência de chamada de escrita não prova êxito ou persistência no jogo.

## 3. Atributos e precisão

Os [612 vínculos](atributos.csv) cobrem 54 atributos de Player em jogador e híbrido e 15 de Coach em três subtipos, nas builds 44497, 48774, 52395 e 52512. Por perfil são 108 + 45 vínculos, não 153 propriedades distintas. Em Coach, 0 é técnico, 1 híbrido e 2 humano. Os deslocamentos são relativos ao bloco de atributos já resolvido, conforme [Player](../../player/atributos/auditoria.csv) e [Coach](../../coach/auditoria.csv).

A verificação associa cada campo ao token do getter e do setter, depois às instruções adjacentes a readByteValue e saveByteValue em 958/959 e 1315/1316. O corpo de cada par executa div ou mul seguido de conv.u1. Os outros 25 atributos técnicos ficam fora desse grupo. Os 15 são Determination, Outfield, Goalkeepers, JudgingCA, JudgingPA, ManHandle, Motivating, Physio, Tactics, Attacking, Defending, Fitness, Mental, Technical e Tactical, com prefixo Coach.

|Teste de reenvio direto ao setter|Fator 1|Fator 5|
|---|---:|---:|
|Valores alterados entre 0 e 100|0 de 101|80 de 101|
|Valores alterados entre 0 e 255|0 de 256|204 de 256|
|Maior perda no reenvio|0|4|

Os [512 casos](precisao.csv) isolam a operação aritmética. O getter não altera o byte. Se 99 for exibido como 19 e esse valor voltar ao setter, será gravado 95 no objeto. Se não houver reatribuição, permanece 99. Os validadores 189 e 1117 podem ainda elevar zero para 1. Essa etapa não integra a tabela aritmética. Os totais não estimam a incidência em partidas. O fator 0 externo ao diálogo causa divisão por zero quando o getter é chamado. Outros fatores podem divergir da escala exibida.

## 4. Persistência e recarga

A [matriz de dez cenários](persistencia.csv) separa o retorno de 639, o arquivo após o diálogo, o objeto ativo, o idioma, a interface e o resultado de uma leitura posterior de configuração. O teste percorre os desvios CIL dos métodos 168, 639, 442, 115, 625, 623 e 638, com retorno de chamadas e falhas simulados. Os eventos 68 e 69 usam o intérprete parcial anterior. Na coluna chamadas constam as chamadas do percurso externo. O ensaio de reinício termina em 638.

|Cenário|Disco após diálogo|Sessão|Configuração no reinício simulado|
|---|---|---|---|
|Cancelar|Anterior|Painel preservado|Anterior|
|OK normal|Novo|Painel limpo|Nova|
|Falha ao excluir|Anterior|Nova|Anterior|
|Falha ao serializar após excluir|Ausente|Nova|Padrões do construtor|
|Falha durante Write|Possivelmente incompleto|Nova|Indeterminada|
|Falha na segunda serialização em memória|Novo|Nova|Nova|
|Idioma ausente|Novo|Idioma anterior|Nova configuração|
|Idioma com falha após substituição|Novo|Idioma parcial e rótulos anteriores|Nova configuração|
|Configuração invalidada depois do OK|Novo antes da invalidação|Nova|Parcial no cenário injetado|
|Configuração removida depois do OK|Novo antes da remoção|Nova|Padrões do construtor|

68/0076 descarta o retorno de 639. 168/005E chama 115 sem reler config.xml. Por isso um erro em 639/0040 pode coexistir com arquivo novo, enquanto uma falha em 442/001A pode deixar o destino ausente. Em 623/0023 a substituição do idioma precede a leitura. Um arquivo inexistente segue outro ramo e preserva o idioma anterior. O mesmo princípio vale para 638/0020. O estado parcial específico depende de onde o leitor falhou.

O cancelamento não desfaz alterações prévias de uma tentativa interrompida. Com índice de idioma −1, o cenário da Fase 09 falha em 68/0030 após alterar a moeda em 0015. O laço de 66/0108–010C não verifica a última posição física na pré-seleção. Nenhum teste presume que toda abertura da janela gere índice negativo.

## Reprodução e limites

Na raiz, com Python 3 sem otimização, use as fontes da Fase 09.

```sh
python tools/consolidacao_preferencias.py
python tools/verificar_consolidacao_preferencias.py
python tools/verificar_consolidacao_preferencias.py /caminho/FMRTE2008 /caminho/FM2008.mapping
```

O [gerador](../../tools/consolidacao_preferencias.py) cruza as matrizes existentes. O [verificador](../../tools/verificar_consolidacao_preferencias.py) compara os arquivos regenerados em diretório temporário e, com argumentos, repete a conferência das imagens e XML. Não houve execução de WinForms, falha real de disco, alteração do editor ou gravação em partidas. Os quatro perfis compartilham o CIL e foram comparados pelas matrizes estáticas. As correções ficam para a modernização.
