# Fase 07 — Nation, Nations e seleções nacionais

A [fase 07.1](consolidacao/README.md) confirma o tipo de N+200 na 52395, delimita a evidência de N+248 e consolida as duas matrizes de acesso.

O editor chega ao país pela equipe selecionada. O RID 518 recebe T, mantém teamPointer e chama 1000 para obter N = D(T+56). D significa leitura de 32 bits. O nome, o ID e os seis valores nacionais pertencem a N. O estádio vem de T. Seleções diferentes do mesmo país podem, portanto, editar o mesmo registro nacional e carregar estádios distintos.

## Como consultar a evidência

O [inventário](inventario.csv) cobre Nations, Nation, NationInformation e nationsInformation. São 58 campos, 49 métodos, 11 propriedades e 2.347 instruções próprias. Com as dependências selecionadas, [195 métodos](metodos.csv) e 12.879 instruções foram conferidos contra o editor. Cada RID tem arquivo indicado no índice. [CIL 0](cil0.csv) e [CIL 1](cil1.csv) preservam operandos, símbolos, blocos, regiões protegidas e sucessores. [Chamadas](chamadas.csv) registra destinos MethodDef e [referências](referencias.csv) identifica os consumidores externos dos quatro tipos. O despacho virtual é descrito abaixo.

A [matriz funcional](funcional.csv) liga oito propriedades aos controles e às instruções nas quatro builds. A [matriz de operações](operacoes.csv) reúne 62 locais de leitura e 14 de escrita por perfil, incluindo a lista alternativa, auxiliares compartilhados, estádio e vínculos de nacionalidade. São 304 ocorrências estáticas. A [matriz da aba de elenco](elenco.csv) destaca 37 leituras por build da interpretação como Club, incluindo ramos condicionais. Não se devem somar as tabelas como operações únicas. 1053 IL_00FA também aparece na primeira matriz. Ações sobre jogadores têm [auditoria própria](../player/coletivas/README.md).

## Arquitetura e continente

```mermaid
classDiagram
DATABASE_RECORD <|-- TEAM_CONTAINER
TEAM_CONTAINER <|-- NATION
DATABASE_RECORD <|-- TEAM_BASE
TEAM_BASE <|-- TEAM
TEAM <|-- NATIONAL_TEAM
DATABASE_RECORD <|-- CONTINENT
NATION "1" o-- "*" NATIONAL_TEAM : vetor de equipes
NATION --> CONTINENT : referência na 52395
```

Na 52395, a [hierarquia RTTI](heranca.csv) e as [tabelas virtuais](tabelas.csv) distinguem NATION 015AA73C, NATIONAL_TEAM 015CA554 e CONTINENT 015CA6EC. O marcador OffsetNation do editor identifica NATIONAL_TEAM. Os construtores em CAD0E1 e CF4BCE chamam as bases TEAM_CONTAINER e TEAM. O índice virtual 4 dos três tipos aponta para 01096C90, que lê +20 do próprio objeto. O mesmo deslocamento em registros diferentes não assegura IDs iguais.

**Continente em N+200 na 52395, inferência estática forte.** Os [bytes e endereços](nativo.csv) permitem reproduzir o encadeamento.

1. O índice virtual 5 de NATION aponta a CA4CA0, que retorna D(N+200). O índice 14 leva a CA68C0. CA68CA entrega o endereço desse campo ao resolvedor C20B60.
2. No ramo C20BA9, o resolvedor acessa a coleção em +24 do gerenciador, consulta a estrutura em +4 e o tamanho em +8. C20BB7 resolve a entrada e C20BBA substitui a referência.
3. O índice virtual 7 de CONTINENT leva a CF6EC0. Essa rotina consulta C21B30 e C216D0 no gerenciador 01B1ECD0. Ambos usam a mesma coleção +24. Essa correspondência sustenta a identificação. A tabela de um objeto apontado em uma partida não foi observada.

Não foi localizado acesso a esse campo em NationInformation. O controle de grupo é de pertencimento à União Europeia em N+245. Não há seletor de continente nesses quatro tipos. Nenhuma associação entre números e nomes de continentes foi presumida.

## Perfis e caminhos de busca

|Build|Inicializador Teams|Marcador NATIONAL_TEAM|Busca Nations alternativa|Cabeçalho alternativo|
|---|---|---|---|---|
|44497|993|0158F37C|0155CBB8|0155CF18|
|48774|994|015B66A4|01583628|01583988|
|52395|992|015CA554|01597188|015974E8|
|52512|991|015CA564|01597188|015974E8|

* **Fluxo normal.** 585 inicia 590. 996 escolhe o [perfil](perfis.csv). Todos chamam 504 em IL_000F. 607 e 995 obtêm LT e tamanho a partir do cabeçalho H. 999 resolve T = D(LT+4i). 1004 testa o marcador em D(T). 1005 retorna n para seleção, c para clube e z para desconhecido.
* **Lista nacional independente.** 588 chamaria 505 e 610. Para uma ocorrência hitN, HN = D(hitN+4). Se D(HN) coincidir com o cabeçalho, 506 lê LN em HN+4 e tamanho em HN+8. 507, 508 e 511 usam D(LN+4i). 510 lê diretamente o ID. 513 faz busca por prefixo e descarta Split. 514 retorna o primeiro ID correspondente. 515 procura pelo ponteiro. Os três laços excluem a última posição. Não há chamada ou delegado direto para 588 no CIL examinado.
* **Janela principal.** 94 aciona jogadores, clubes e técnicos. 95 cria três workers. 90 e 100 não têm referência direta identificada. 100 chamaria 105. As buscas por equipe 91 e 107 permitem que 110 reclassifique o resultado recebido como c por meio de 1005 em IL_09F5. O ramo n direto usa 999 em IL_0955 e o reclassificado em IL_0B21. Ambos constroem Nation.
* **Pesquisa modal.** 487 busca primeiro o ID da equipe T+20 por 984 e 997 e só então aplica 1004. Um primeiro resultado não nacional pode impedir outra correspondência. 488 busca por prefixo com 982 e filtra as seleções. O índice retornado pertence a Teams. 551 usa esse modo para guardar N na relação. 553 consulta o nome e classifica referências.
* **Tela corrente.** Em 169, uma equipe encontrada que não seja c encerra o ramo. Se o caminho posterior de 515 for atingido, o índice de LN é passado a 110 como n e reutilizado em LT. A equivalência entre essas listas não foi demonstrada.

## Campos nacionais e interface

Offsets decimais. Os endereços IL abaixo são dos RIDs 540 e 541. O [comparativo nativo](nativo.csv) mostra os dois sentidos de serialização da 52395 nas rotinas apontadas pelos índices virtuais 13 e 15.

|Campo|Offset|Tipo no editor|Carga|Gravação|Uso nativo 52395|
|---|---:|---|---|---|---|
|ID|20|Int32|0045|—|01096C90|
|Nome|40|referência|007B|—|resolução pelo editor|
|Desenvolvimento|244|Byte|000F|0012|CA9863 / CAA604|
|União Europeia|245|Byte|0033|0042|CA9879 / CAA61C|
|Importância do futebol|246|Byte|0057|005A|CA988F / CAA634|
|Padrão da liga|247|Byte|0069|0072|CA98A5 / CAA64C|
|Fator econômico|249|Byte|0021|002A|CA98D1 / CAA67C|
|Reputação|268|Int16|008D|008A|CA9837 / CAA5D3|

O jogo também serializa um byte em +248. A função desse byte permanece aberta. 541 o preserva. Em CA7DF8 e CA7E14 o jogo estende o sinal de +247 e +246 em um cálculo. O editor expõe ambos como Byte. Isso não determina por si só o domínio válido em partidas.

O nome de 540 passa por Clubs.getNameAtPtr (980). 509 e 511 usam 512. Para X = N+40, ambos resolvem D(D(X)+8) e chamam 594, que lê blocos de 32 bytes em UTF-16LE. Os seletores de nacionalidade chamam 1001 e 974 para a forma curta em N+56. A pesquisa de equipes também consulta a forma longa. txtNationID exibe o nome em 1161 IL_00C4 e fica somente leitura. A tradução l301 confirma essa função. O identificador numérico é carregado, sem edição nessa página.

116 em IL_02CA chama 127, que cria o controle, limpa a página anterior e chama load virtual em IL_0084. 1161 resolve T novamente. Há [dez vínculos](vinculos.csv), três numéricos nacionais e sete de estádio. 1159 preenche as listas na ordem dos [dois idiomas](idiomas.csv). Na carga o índice é valor menos um. Em 1162 o valor volta a ser índice mais um, convertido para byte. Zero corresponde a índice −1. Não há normalização explícita prévia para valores acima da quantidade de itens.

|Valor|Desenvolvimento|UE|Importância|
|---|---|---|---|
|1|Desenvolvido|Não pertence|Muito importante|
|2|Em desenvolvimento|Pertence|Importante|
|3|Terceiro Mundo|—|Desnecessário|
|4|—|—|Desnecessário|

As chaves 0032 e 0033 têm textos distintos em inglês e idênticos em português. Mesmo assim, os índices continuam distintos. Alterar a tradução fica reservado à modernização.

131 chama save virtual em IL_003A. 1162 atualiza os três seletores e chama 520. Este chama 541 em IL_0006 e só depois 1076 se houver estádio. Os seis retornos nacionais e os seis de estádio são descartados com pop. A mensagem de salvamento em 131 não confirma persistência. A rotina não grava o país de um jogador ou técnico.

## Seleções, estádio e elencos

519 constrói NationInformation, lê S = D(T+108) e só instancia Stadium quando S é diferente de zero. 1161 oculta o grupo quando ausente. 1075 e 1076 abrangem capacidade +56, assentos +60, capacidade utilizada +64, expansão +68, comprimento +78 e largura +80. O nome em S+36 é consultado sem gravação. A reputação nacional em N+268 é independente da reputação de equipe em T+112 usada por Club.

O mesmo +108 em N é a quantidade de equipes, um byte. 519 aceita qualquer quantidade positiva e percorre D(D(N+104)+4j). Para cada equipe, 1078 lê tipo em +60 e quantidade em +184. A lista em +180 é percorrida para 1 a 199 jogadores. 787 exige o marcador comum. Entradas rejeitadas ficam nulas. Ver [restrições dos híbridos](../club/consolidacao/README.md).

|Código|Modelo de seleção na 52395|RID 1138|
|---|---|---|
|0|Principal, conforme despacho geral de equipes|Nome sem sufixo|
|3|B|B|
|9, 10, 11|Sub-23, Sub-21, Sub-19|Sub23, Sub21, Sub19|
|12|Sub-18|Desconhecida|
|18|Sub-20|Sub20|
|13|Sem ramo específico nos seis modelos nacionais examinados|C|

Os [modelos nacionais](categorias.csv) foram extraídos das comparações específicas do formatador. Não se transferiu automaticamente o significado de reservas de clube para seleções. Os modelos não demonstram quais equipes existem em cada país.

**A aba de elenco faz uma segunda carga.** 110 cria clubPlayers em IL_09D7 ou IL_0BA3. 116 chama 120 em IL_04A8. O despacho virtual de 120 chega a 1138, que instancia Club em IL_0019. A coleção Nation.PlayersList só tem referências diretas em 519. Club volta a resolver N e aplica o layout de clube a esse endereço. Entre as leituras estão a tentativa de validar finanças em N+284 e a consulta a filiações em N+308 e N+312. Nenhuma delas comprova a existência desses objetos no país. A rota Club também limita as equipes a 199 e constrói Stadium sem a guarda nacional. São riscos estruturais. Não houve reprodução de falhas em uma partida.

1141 ignora nulos na grade. 1142 e 1143 navegam por ponteiro de jogador. 1144–1146 delegam a 749, excluem o último elemento e não protegem cada referência. A abertura da página não implica que saveClubInfo tenha sido chamado.

## Nacionalidades e vínculos

|Origem|Leitura|Gravação|Efeito|
|---|---|---|---|
|Clube C|975 e 1053 em C+220|Ausente em 1054|1029 exibe o nome|
|Player comum|747 IL_0250 em P+316|749 IL_012E em P+316|Ponteiro nacional|
|Player híbrido|747 IL_0206 em P+80|749 IL_012E em P+316|Desvio de 236 bytes com a mesma base|
|Coach, inclusive híbrido e humano|1232 IL_029A em Q+80|1233 IL_0093 em Q+80|Ponteiro nacional|

P e Q são as bases recebidas por cada modelo. 399 e 240 percorrem Teams até tamanho menos um, filtram 1004, deduplicam pares de nome e ponteiro e ordenam por nome. 422/423 e 263/264 ligam a seleção ao objeto correspondente. NationID de Player é separado de NationInformation.NationID. 1085 manipula o ID e o ponteiro na clonagem, mas 749 persiste o ponteiro. Ver [identidade](../player/identidade/README.md) e [comissão técnica](../coach/consolidacao/README.md).

## Fontes e reprodução

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A comparação nativa usa o fm.exe 8.0.2.52395 fornecido, PE32, base 0x00400000, SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d. As outras builds são perfis do editor. Não houve execução do jogo, alteração de partidas ou publicação dos binários.

Na raiz, com as imagens externas indicadas e as tabelas versionadas, execute

```sh
python tools/nation.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_nation.py
```

A geração confere o CIL e os dados nativos. O verificador offline regenera os CSV independentes das imagens, compara os locais de operação e interpreta 540 e 541 sobre dados sintéticos. O leitor de nomes é simulado. O teste verifica a ordem, a largura, o descarte de retornos falsos e a preservação do ID, nome e byte +248. A validação estática das quatro builds não substitui a comparação nativa das três imagens restantes nem testes de execução.
