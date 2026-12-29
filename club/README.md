# Fase 06 — Club, Clubs, Teams e PlayersList

A [auditoria 06.1](consolidacao/README.md) complementa esta etapa com os códigos nativos de equipe e a largura de F+72.

A seleção identifica uma equipe. O construtor 1052 recebe T, conserva esse endereço em teamPointer e chama 1000 para obter C. Duas equipes do mesmo clube compartilham as informações institucionais e podem ter reputação, estádio, classificação e jogadores diferentes. O inventário não contém uma classe gerenciada Team singular. A instância Club combina duas bases.

## Identificação e hierarquia

D(x) indica leitura de 32 bits no endereço x. Os deslocamentos são decimais. [Perfis](perfis.csv) separa o valor procurado, o marcador do cabeçalho e os três marcadores de objetos. [Offsets](offsets.csv) preserva inclusive os nomes originais e os campos sem consumidor como OffsetSquadTotalNumber. Os quatro inicializadores 993, 994, 992 e 991 chamam 967 e usam o mesmo layout relativo.

|Build|TEAM|NATIONAL_TEAM|CLUB_FINANCE|
|---|---|---|---|
|44497|0156FD5C|0158F37C|0155EEDC|
|48774|01596E8C|015B66A4|01585954|
|52395|015A9E0C|015CA554|015994B4|
|52512|015A9E0C|015CA564|015994B4|

Em 52395, os [localizadores e tabelas virtuais](tabelas.csv) e [descritores de bases](heranca.csv) identificam OffsetClub como TEAM. CLUB tem tabela própria em 015996C4 e STADIUM em 015E8ED4. O diagrama reduz as bases secundárias, detalhadas com seus deslocamentos no CSV. A associação de T com C descreve o caminho de clubes no editor.

```mermaid
classDiagram
DATABASE_RECORD <|-- TEAM_CONTAINER
TEAM_CONTAINER <|-- CLUB
DATABASE_RECORD <|-- TEAM_BASE
TEAM_BASE <|-- TEAM
TEAM <|-- NATIONAL_TEAM
DATABASE_RECORD <|-- STADIUM
CLUB_FINANCE_BASE <|-- CLUB_FINANCE
CLUB "1" o-- "*" TEAM : equipes
TEAM --> STADIUM : campo
CLUB --> CLUB_FINANCE : finanças
```

O RID 585 inicia 590, que consulta 996. Para cada ocorrência hit, 607 lê H = D(hit+4) e compara D(H) ao cabeçalho. Cada acerto reinicializa LT = D(H+4) e N = D(H+8) por 995. O último acerto prevalece. O incremento de progresso também ocorre sem acerto. A rota separada 589, 969, 606 e 968 produziria LC para clubes. Ela não é iniciada por 585 e 969 devolve −1 na 52395. Isso não impede a rota de equipes.

* 999 resolve T = D(LT+4i). 1005 classifica D(T) como seleção (n), equipe de clube (c) ou desconhecida (z). Para c, C = D(T+56). Para n, o mesmo deslocamento fornece a entidade nacional. 240 e 399 usam 1004 para montar os seletores de país de técnicos e jogadores. 518 reaproveita 1000. 310 obtém o nome na classificação.
* 91, 487 e 492 chegam à busca 984. O primeiro ID correspondente em T+20 vence, embora 997 se chame getClubIdAtIndex. 971 e 1053 leem C+20. A igualdade dos dois IDs não é garantida. A família 970–976, 979, 981 e 983 oferece o caminho por LC.
* 107, 488 e 493 chegam a 982. A busca testa prefixos dos dois nomes com InvariantCultureIgnoreCase. O resultado de Split é descartado. Contains usa o primeiro índice de C encontrado por 1002, mas Add inclui o índice corrente. 1002 não verifica a categoria principal. 982, 984 e 1002 usam i menor que N−1, excluindo a última posição física. Não foi demonstrado que ela seja uma sentinela.
* 110 em IL_09F5 e IL_0A0B classifica e constrói Club, cria links para país e liga e oferece clubDetails, clubPlayers e clubAffiliations. 130, 120 e 119 instanciam os controles. As cargas 577, 1138 e 216 constroem objetos próprios. 279 consulta os nomes nos contratos e 551–553 tratam referências de relações. Não há enumeração da comissão por PlayersList. Ver [Coach](../coach/README.md) e [referências externas](referencias.csv).

## Campos e gravação

A [matriz por instrução](operacoes.csv) identifica build, RID, IL, sentido, endereço, campo de configuração, função, largura e instrução seguinte. Cada perfil tem 90 locais de leitura e 28 de escrita. Inclui a rota alternativa de clubes, callbacks, teste do jogador, nomes de liga e país e data do jogo. São locais estáticos, sujeitos a condições e repetições. As operações internas de Player após a delegação são tratadas em [coletivas](../player/coletivas/README.md).

|Base e RIDs|Campos e larguras em bytes|Comportamento|
|---|---|---|
|C 1053/1054|20 ID, 40 nome longo, 56 curto, 220 país, todos 4|Somente leitura, inclusive quando existe setter para ID|
|C 1053/1054|224 academia, 225 formação, 234 profissionalização, 235 instalações, todos 1|Leitura e escrita|
|C 1053/1054|232 moral, 2|Relida antes de escrever|
|C 1053/1054|244 média, 248 mínimo, 252 máximo de público, todos 4|Escrita na ordem média, máximo, mínimo|
|T 1053/1054|84 liga e 108 estádio, 4 cada|Ponteiros somente lidos|
|T 1053/1054|96 última posição, 1 e 112 reputação, 2|Ambos gravados|
|F = D(C+284), 1022–1024|4 caixa, 64 saldo restante, 68 orçamento de transferências, 184 orçamento salarial, 192 gasto salarial, todos 4. Percentual em 72, 1|Todos exceto 192 são gravados|
|S = D(T+108), 1075/1076|56 capacidade, 60 assentos, 64 capacidade usada, 68 expansão, todos 4. Comprimento 78 e largura 80, 1 cada|Seis escritas. O nome em 36 fica fora|

Para um endereço X de nome, 980 resolve D(D(X)+8) e 594 lê blocos de 32 bytes em Unicode UTF-16LE, procurando dois zeros consecutivos. X é C+40, C+56 ou S+36. 1075 conserva o endereço S+36 para 1065. 1026/1027 voltam ao clube pelos auxiliares 974/973. 298/299 e 509/512 seguem o mesmo padrão com liga+60 e país+40. 1028 devolve texto vazio para liga nula.

Os [19 vínculos](vinculos.csv) incluem Text e Checked. Os [52 eventos](eventos.csv) permitem seguir validações, seleção e botões. 576 e 577 exibem profissional, semiprofissional e amador por índice igual ao valor menos um. 578 recompõe índice mais um. Para caixa e quatro valores orçamentários, 1093–1096 e 1101 convertem libras por multiplicação e divisão, com Round e conversão inteira. Moeda 0 usa euro a 1,45 e 2 usa dólar a 1,93. O caminho restante usa o inteiro direto.

### Divergências preservadas

1. 1054 lê C+232 em IL_0071, substitui _morale em IL_0076 e grava em IL_0088. O valor digitado pode ser perdido mesmo com uma escrita bem-sucedida.
2. 578 atribui WageUsed em IL_00DC, IL_01AA ou IL_024F. 1024 lê F+192 em IL_0069. 1023 não o escreve.
3. Se D(F) divergir do marcador, 1053 define Finances como null. 577 oculta o grupo em IL_02FE. 578 tenta converter os textos e acessar Finances sem guarda antes de chamar 1054. A falha pode impedir o salvamento. O próprio 1054 testa a referência.
4. 1054 salva estádio, filiações, finanças se presentes, clube e equipe. As 28 chamadas diretas de escrita dos quatro gravadores descartam o retorno com pop. Não há reversão conjunta. Salvar detalhes pode regravar filiações carregadas antes de uma edição em outra página.

## Filiações

1056 lê o vetor em C+308 e a quantidade em C+312 (byte). Para 1 a 199, 1059 resolve A = D(D(C+308)+4i). 1060 regrava todos os campos. Em A+0 e +4 ficam os ponteiros dos clubes principal e associado, em +12 a máscara e em +44 o pagamento anual, todos de 32 bits. Benefício principal +16, dia +24 e ano +26 ocupam 16 bits cada.

216 lista a contraparte e chama 215 para exibir a primeira. 228/229 transformam o índice retornado pela pesquisa em T e depois C. 217 usa a moeda configurada, DayOfYear menos um e o ano. 1097 soma os dias a 1º de janeiro. 217 chama 1057 para toda a coleção. A seleção é usada diretamente como índice. Uma contagem de 200 a 255 impede a construção do vetor, mas passa na guarda positiva de 1057.

221 decodifica BitArray. 219 reconstrói a máscara apenas com os bits 0, 1, 2, 3, 8, 9 e 11 (0xB0F). Bits extras da entrada editada podem desaparecer. Já 220 acrescenta uma opção para o código principal desconhecido. 218 recupera a chave. Os seis códigos conhecidos são 33, 65, 261, 389, 513 e 1025. Os [rótulos originais](rotulos.csv) associam cada chave aos dois idiomas.

## Equipes e elencos

1053 aceita 1 a 199 equipes pelo byte C+108. Para cada Tᵢ = D(D(C+104)+4i), 1078 lê o tipo em Tᵢ+60. 1138 apresenta a ordem do vetor e seleciona o índice zero quando há itens. A escolha inicial não testa o tipo.

|Tipo|Exibição|
|---|---|
|0|Nome sem sufixo, candidato a principal|
|3, 13|B, C|
|9, 10, 11, 18|Sub23, Sub21, Sub19, Sub20|
|Outros, inclusive 12|Desconhecida|

O editor não oferece rótulos independentes para reservas e Sub-18. A [análise nativa posterior](consolidacao/categorias.csv) identificou os códigos 1 e 12 na 52395.

1078 lê o total em Tᵢ+184. Zero encerra a carga. O vetor gerenciado é alocado antes do limite de 200. Para 1 a 199, P = D(D(Tᵢ+180)+4j). 787 exige D(P) igual a OffsetPlayer antes de chamar 744. O marcador específico do híbrido não é testado como alternativa. Entradas rejeitadas permanecem nulas.

1141 ignora nulos, usa nome comum ou primeiro nome e sobrenome e inclui ponteiro, CA, PA, país, idade e quatro estatísticas internacionais. A idade deriva da diferença em ticks convertida em DateTime.Year menos um. 1142 e 1143 convertem a coluna zero em índice por 772 para adicionar uma linha ou todas à lista principal.

1144 e 1145 limpam IsInjured e IsBaned respectivamente. 1146 define felicidade e moral em 100, insatisfação em zero e condição e ritmo em 10000. Os três chamam 749 por jogador. O limite é comprimento menos um, exclusivo. Com um único jogador, nenhum é processado. A guarda da coleção não protege um elemento nulo. A moral individual de 1146 é distinta da moral institucional de 1054.

## Evidência e reprodução

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A comparação nativa usa o fm.exe 8.0.2.52395 fornecido, PE32, base 0x00400000, SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d. As outras builds são perfis do editor. Não houve execução do jogo, alteração de partidas ou publicação dos binários.

[Inventário](inventario.csv) dos oito tipos de domínio e três controles, com 164 métodos e 8.790 instruções. [Métodos](metodos.csv) indica qual arquivo CIL consultar por RID. Com dependências selecionadas, são 229 métodos e 13.184 instruções conferidas contra o editor. [Chamadas](chamadas.csv) liga os operandos MethodDef aos destinos. O CIL mantém os blocos, sucessores e referências externas.

```sh
python tools/club.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_club.py
```

O primeiro comando requer os originais nos caminhos indicados. O segundo regenera as tabelas independentes dos binários e interpreta os gravadores com endereços sintéticos, finanças presentes e ausentes e retornos de falha. A correspondência de RTTI identifica classes na 52395. A semântica de cada campo no jogo e a persistência em partidas não foram validadas dinamicamente.
