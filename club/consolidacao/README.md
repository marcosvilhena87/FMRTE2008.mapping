# Fase 06.1 — Auditoria de Club e Team

Na 52395, o código **1** identifica reservas, **3** identifica B e **12** identifica Sub-18. O FMRTE dá o mesmo rótulo genérico a 1 e 12. Outra divergência afeta o percentual financeiro. O editor acessa o byte baixo de um valor que o jogo usa como inteiro de 32 bits.

## Evidência e abrangência

A [matriz funcional](funcional.csv) agrupa os [472 acessos da fase 06](../operacoes.csv) por perfil, expressão de endereço e largura. São 62 grupos por build, com 90 leituras e 28 gravações. Cada ocorrência tem RID e IL. A coluna de escrita vazia significa ausência de chamada direta no escopo. As expressões podem representar vários objetos. Por exemplo, X é o endereço de um campo de nome. A [fase 06](../README.md) define as bases e dá acesso ao CIL completo dos métodos selecionados. As contagens não medem execuções em uma partida.

Os quatro perfis foram conferidos no mesmo FMRTE.exe. Os [trechos x86 e dados](nativo.csv) pertencem exclusivamente ao fm.exe 52395, com os hashes e fontes da fase 06. Os endereços são virtuais na imagem com base 0x400000. Não se atribuem os rótulos, larguras ou endereços nativos às outras três builds sem confirmação. Nenhuma partida foi aberta ou alterada.

## Identificadores e navegação

|Domínio|Resolução|Consumidor e consequência|
|---|---|---|
|Índice global i|999 lê T em LT+4i|Seleciona uma equipe. Não é o ID gravado no registro|
|ID da equipe|997 IL_000B e IL_0018 leem T e D(T+20)|984 IL_000B consulta esse ID e retorna o primeiro acerto em IL_0045|
|Clube vinculado|1052 IL_0008 chama 1000 IL_000A para obter C = D(T+56)|O construtor conserva T e C. Para seleção nacional a base vinculada tem outro significado|
|ID institucional|971 IL_0018 via LC ou 1053 IL_006A via C|1053 IL_006F armazena D(C+20) em _clubID|
|Índice de retorno|1002 IL_001C compara o vínculo com C|Primeiro acerto dentro de i menor que N−1, sem verificar T+60|
|Índice local do elenco|1053 IL_01BD resolve D(D(C+104)+4j)|1138 IL_0262 seleciona j igual a zero quando há itens|

O nome OffsetClubID é compartilhado. O tipo de registro vem da base. No jogo, 0xCA3C3F e 0xC6AA35 conduzem a bases distintas que chamam 0x417890. O construtor comum inicializa +20 e +24 com −1 em 0x4178E8. A interpretação de +20 como identificador usado pelo editor decorre do CIL. O papel de +24 não foi inferido. Os testes executam 971 e 997 com o mesmo índice e IDs sintéticos 111 e 222. A pesquisa por nome 982 usa 1002 na verificação de duplicata em IL_0075, mas adiciona o índice corrente em IL_0089. Nenhum desses caminhos garante a escolha da principal.

## Equipes principais, reservas e base

A [tabela de categorias](categorias.csv) registra os endereços das comparações e dos textos. O formatador de nomes em 0xC7EB5C usa um código intermediário em EBP+44. Esse deslocamento pertence ao formatador. Em TEAM, o tipo fica em T+60. O jogo utiliza comparações DWORD, inclusive em 0xC7D900, e há extensão de sinal de byte em 0xC7D4B8. O editor lê um byte em 1078 IL_0008. Para os códigos de 0 a 20 a representação coincide.

|Código|Evidência na 52395|Resultado do RID 1138|
|---|---|---|
|0|Main Team pelo despacho em 0xC7CC00|Nome do clube|
|1|Reserves em 0xC7EC88|Desconhecida|
|2, 3, 13|A, B, C|Desconhecida, B, C|
|9, 10, 11, 12, 18|Sub-23, Sub-21, Sub-19, Sub-18, Sub-20|Somente Sub-18 cai no padrão|
|14, 15, 16, 17|(A) amadora, II, 2, 3|Desconhecida|
|4–7, 8, 19, 20|Superdraft A–D, Waiver List, Supp e nome curto|Desconhecida|

Há critérios sobrepostos. 0xC7D0D0 agrupa 0 e 2. 0xC7D0F0 agrupa 1 e 16. 0xC7D110 aceita 10, 11, 12 e 18, excluindo 9. 0xC7D900 aceita 3 e 13–17. O código 16 satisfaz dois desses predicados. Um rótulo não determina sozinho as regras de competição. Os modelos especiais tampouco demonstram a existência de cada tipo em qualquer clube.

O [despacho interpretado](despacho.csv) cobre os 256 valores possíveis do byte nas quatro builds. Sete têm caminhos específicos e 249 chegam a IL_0201. Dentre os 21 códigos examinados no jogo, 14 chegam ao padrão.

## Jogadores-técnicos

O vetor em T+180 fornece um ponteiro por posição. 1078 IL_004E e IL_0055 passam esse ponteiro diretamente ao RID 787. A comparação em IL_000D aceita apenas OffsetPlayer. Na falha, IL_005A salta sobre o construtor 744 e o armazenamento IL_0069. O elemento permanece nulo.

|Build|OffsetPlayer aceito|PERSON híbrido rejeitado|
|---|---|---|
|44497|015636AC|015AB424|
|48774|0158A11C|015D2754|
|52395|015AB414|015E9CDC|
|52512|015AB414|015E9CEC|

Na [RTTI do híbrido](../../player/hibridos/tabelas.csv), a 52395 tem tabelas 015EA0D4 na origem, 015E9FC4 em +232 e 015E9CDC em +292. Nenhuma tabela do híbrido coincide com a aceita pelo filtro. Os [resultados por perfil](elenco.csv) referem-se aos marcadores, sem estabelecer se um híbrido foi incluído no vetor de uma partida ou sob qual base.

1141 IL_005F pula nulos e IL_02DC percorre toda a coleção. 1142 e 1143 resolvem os jogadores exibidos pelo RID 772. Os comandos 1144–1146 excluem o último elemento e não verificam cada referência. Se uma entrada rejeitada vier antes do último índice, pode interromper a ação após gravações anteriores. Com apenas uma entrada, não há iteração. Ver [auditoria de coletivas](../../player/coletivas/README.md).

## Evidência financeira

O vínculo em C+284 é inicializado em 0xC6AC2B. 1022 verifica a tabela em F antes da carga. Na 52395, a tabela 015994B4 aponta pelo índice 2 para 0xCCB470. Essa rotina passa endereços a 0xF44D30, que fornece tamanho quatro em 0xF44D3B. Os nomes comerciais abaixo vêm do editor.

|Campo|Offset|IL de leitura 1024 / escrita 1023|Evidência nativa|
|---|---|---|---|
|Caixa|4|000D / 0014|Inicialização DWORD em CC3539|
|Restante|64|0052 / 004D|CCB491 e incremento em C6A7E4|
|Transferências|68|0024 / 0027|CCB479 e mesmo incremento em C6A7E7|
|Percentual|72|0080 / 0060|CCB88C, CD3E63 e CC7B94|
|Orçamento salarial|184|003B / 003A|CCB707|
|Gasto salarial|192|0069 / ausente|CCB664. O setter de 578 só muda o objeto|

O índice virtual 17 conduz a 0xCC7B90. A rotina lê F+72 como DWORD, testa os limites zero e 100 e usa o fator 0,01 no intervalo intermediário. 0xCD3E63 inicializa quatro bytes com 100. O FMRTE emprega 597 e 605, ambos de um byte. Com 100 inicial, gravar 50 produz 50. Com o valor sintético 356 (0x164), o editor lê 100 e a mesma gravação deixa 306 (0x132). O teste demonstra a preservação dos bytes altos. Não prova que valores fora da faixa ocorram em partidas. A escrita de moral e as demais divergências da fase 06 continuam preservadas.

## Filiações

O registro A separa a máscara de 32 bits em +12 do código principal de 16 bits em +16. 1059 lê ambos em IL_0047 e IL_0075. 1060 escreve em IL_0042 e IL_0072.

* 221 IL_005A consulta os bits por chave. 223 oferece os índices 0, 1, 2, 3, 8, 9 e 11. 219 soma potências de dois a partir de zero. A passagem pela edição 217 equivale a aplicar AND com 0x00000B0F. A máscara complementar é 0xFFFFF4F0. Os [32 bits](bits.csv) e as [128 combinações](combinacoes.csv) incluem casos com todos os bits ocultos ligados.
* Exemplo sintético de perda de informação — 0x00001001 volta como 0x00000001. O bit 12 não tem opção gráfica. A semântica dos 25 bits sem controle permanece indeterminada.
* Os códigos principais 33, 65, 261, 389, 513 e 1025 são chaves inteiras. 220 acrescenta a chave desconhecida e 218 a recupera. A máscara de +12 não deve ser aplicada a +16.
* 217 reconstrói o registro selecionado e chama 1057 em IL_0163. 1057 percorre todos os registros. A chamada direta de 1054 em IL_0018 também grava a coleção, mas não passa por 219. Nesse caminho os bits carregados podem permanecer intactos. Ainda existe risco de regravar uma cópia antiga.

## Reprodução

Na raiz, com os mesmos arquivos externos da fase 06, execute

```sh
python tools/club.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/consolidar_club.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_club.py
python tools/verificar_consolidacao_club.py
```

O segundo comando confere o binário nativo e 232 métodos do editor, incluindo os três inicializadores adicionais. O último funciona offline com as tabelas versionadas. Ele executa trechos de CIL para os identificadores, filtro e despacho, compara a matriz com cada operação original e usa modelos sintéticos para as máscaras e a largura financeira. A validação dinâmica de elencos e persistência fica em aberto.
