# Fase 04.13 — Auditoria final de Player

A auditoria estática fecha o inventário definido abaixo para os quatro perfis do editor. Os dois riscos de endereço mais abrangentes estão no salvamento geral. A gravação de posições troca os bytes de MAC e MAD em ambos os tipos. No híbrido, Player grava as três referências de nomes e o país 236 bytes além das respectivas leituras. A rota de Coach conserva os endereços. Mesmo sem editar esses campos, salvar movimentos ou dados pessoais pode alcançar as duas operações.

## Como consultar

1. Filtre [funcional.csv](funcional.csv) por build, perfil e função. São 27 entradas comuns e 30 híbridas por build, incluindo ausências e caminhos condicionais. Os RIDs agrupam evidências relacionadas. A sequência não implica chamada direta entre métodos consecutivos.
2. Use [campos.csv](campos.csv) para identificar grupo, largura, origem, destino, auxiliar e RID/IL de cada operação. A [comparação](comparacao.csv) alinha 129 campos graváveis comuns aos dois perfis por build. Os seis campos graváveis de LoanContract são exclusivos da rota comum.
3. Siga os códigos P01–P27 em [achados.csv](achados.csv). Cada entrada distingue o comportamento demonstrável, a referência CIL e o teste ainda necessário. As categorias incluem limites, conversões e riscos condicionais. Não equivalem a 27 defeitos observados em execução.
4. Procure o RID em [cobertura.csv](cobertura.csv). A coluna listagem é relativa a [cil](../../cil/). O índice usa RID decimal e offset IL hexadecimal. O campo etapas mostra as ocorrências em cada recorte. A etapa 0 designa a base de Player.

## Escopo e evidência

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

O extrator comparou os 1.421 MethodDefs com o arquivo original por posição, opcode e operando. São 1.375 corpos com 76.520 instruções e 46 métodos sem corpo CIL. A comparação das projeções anteriores com as listagens também considera o símbolo resolvido. A evidência nativa é a da imagem 52395 documentada em [hierarquia](../hibridos/README.md), [identidade](../identidade/README.md), [empréstimo](../emprestimo/README.md) e [lesões](../lesoes/README.md). Os três outros perfis têm evidência do editor. Não houve execução do jogo.

### Critério independente para medir cobertura

O núcleo inclui os tipos Player, PlayerInfo, PlayerAttributes, Positions, Personality, Contract, LoanContract, Relations, Relation, Players, Contracts, PlayersList, Persons, Coach e CoachAttributes. Inclui também os controles playersPrefMoves, contractsInformation, playersPositions, personInformation, relation, cloneCenter, playersAttributes, clubsPlayers, relations, staffAttributes e staffInformation. Os nomes diferenciam maiúsculas de minúsculas. A inclusão da tela técnica completa dá cobertura a controles compartilhados e não afirma que toda a tela está disponível ao híbrido.

Foram procurados em todo o CIL operandos TypeDef, FieldDef e MethodDef desses 26 tipos. Há [89 referências externas ao núcleo](referencias.csv) em 25 métodos. Foram incluídos os corpos completos desses consumidores. O critério não presume resolução de reflexão, estruturas nativas, referências apenas em assinaturas ou de toda a cadeia transitiva de chamadas.

|Conjunto|Métodos|Instruções distintas|
|---|---:|---:|
|Player em sentido estrito, incluído no núcleo|33|527|
|Núcleo de 26 tipos|750|48.037|
|Consumidores diretos externos|25|2.369|
|Escopo exigido e coberto|775|50.406|
|Contexto adicional|88|5.200|
|Total consolidado sem repetição|863|55.606|

O [balanço das etapas](etapas.csv) reúne a base e as doze especializações. Antes da consolidação havia 802 métodos distintos e 46.814 instruções, mas só 719 dos 775 métodos exigidos. O [complemento](complemento.csv) acrescenta 56 métodos faltantes e cinco de contexto para a pessoa da tela atual, totalizando 8.792 instruções. Os 558 MethodDefs restantes seguem no inventário geral. Cobertura de instruções aqui significa presença integral e conferida do corpo em uma projeção. Não mede cobertura de execução de branches.

### O que a revisão acrescentou

* **Navegação da tela atual.** 84/165C registra 169. Com gameLoaded, 1098 lê a referência da tela. 169 tenta equipe, jogador, seleção e liga. Se encontrar equipe de tipo diferente de 99, retorna sem tentar os demais. 773 usa o ajuste comum de 236. Não há tentativa específica via Persons. O resultado para um híbrido depende da referência e do índice real.
* **Carga e pesquisa.** 789 zera o ponteiro e o tamanho de Players. 1193 inicializa a lista de pessoas e coachsIndexs. 586/0041 registra 609, que verifica os candidatos e chama 1174 em IL_0031. Os RIDs 1190 e 1191 completam a leitura do sobrenome e nome comum de técnicos. Em 1185 a consulta de uma palavra usa StartsWith nas cadeias carregadas. A comparação de jogadores comuns por 595 usa Regex.
* **Interface técnica.** Os [40 controles](validacao_tecnica.csv) se distribuem entre 15 validações por 189, dependentes do multiplicador, e 25 por 210, limitadas a 20. O registro adicional em 184/49B6 pertence ao próprio controle de usuário. 210 exige TextBox. Não existe um 41º campo ali. Os sete perfis técnicos alteram currentS por 196. O retorno 1233/02C4 do subtipo 1 impede a persistência das habilidades e reputações técnicas por essa rota. Os 40 atributos seguem por 1316.
* **Retificação da etapa 04.8.** 1085/0040 deixa a segunda construção do destino no local 2. O local 3 recebe currentP em 0042–0047. A coleção do destino é atribuída a currentP em 00F2–00F7. 749 não escreve relações. A conclusão sobre ausência de transferência dos vínculos permanece válida.

## Bases e endereços

P é a referência recebida pelo editor. Para o comum representa o início do jogador. Para o híbrido representa PERSON. D indica leitura de ponteiro de quatro bytes. A é compartilhada por atributos e posições. Os valores absolutos da coluna tela atual são os literais de 1098. As equivalências nativas são confirmadas apenas para 52395.

|Build|Marcador comum|Marcador híbrido|A comum|A híbrida|Tela atual|
|---|---:|---:|---|---|---|
|44497|22427308|22721572|D(P+200)|D(P−92)|0x023DD7CC|
|48774|22585628|22882132|D(P+204)|D(P−88)|0x019043DC|
|52395|22721556|22977756|D(P+204)|D(P−88)|0x0191C57C|
|52512|22721556|22977772|D(P+204)|D(P−88)|0x0191C57C|

S é a personalidade em D(P+440) ou D(P+204). R é a raiz contratual em D(P+396) ou D(P+160). C = D(R) quando válido. L vem de D(R+4) no comum. H é o cabeçalho em D(P+444) ou D(P+208). E = D(H+4) + 8i. T = D(P−16) no componente técnico híbrido. B = D(P+48) nos dois caminhos do editor, o que coincide com o sobrenome no híbrido.

|Por build|Comum|Híbrido|
|---|---:|---:|
|Pares com mesmo endereço relativo|133|193|
|Pares divergentes|2|6|
|Linhas só de leitura|8|17|
|Total|143|216|

As 1.436 linhas representam 1.336 pares e 100 leituras sem escrita associada. A matriz conserva rotas alternativas, inclusive os grupos acessíveis por Player e Coach, e uma entrada de relação. Inclui alguns ponteiros e cabeçalhos só de leitura. Não mede campos físicos únicos, raízes transitórias ou volume por clique. As quatro escritas de Relation são separadas das 131 potenciais de savePlayer comum. As contagens de 04.11 e 04.12 não devem ser somadas novamente.

Dos 129 pares comparáveis por build, 105 mantêm deslocamentos relativos, 14 usam diferença de 292, seis usam 236 e os quatro da identidade usam 236 na leitura e zero na escrita ao comparar os perfis. Igualdade relativa não garante validade da base. Os dois erros de posição estão entre os 105, pois ambos os perfis fazem a mesma troca.

## Revisão cruzada e homologação pendente

|Etapa|Ponto de controle para a modernização|
|---|---|
|[04.1](../info/README.md)|Verificar moral 100 versus limite 20, calendário e reenvio de PlayerInfo|
|[04.2](../atributos/README.md)|Comparar byte bruto com retorno pela escala e CA/PA temporárias|
|[04.3](../posicoes/README.md)|Testar MAC e MAD distintos após gravação direta e indireta|
|[04.4](../personalidade/README.md)|Distinguir base comum e cópias gerenciadas em momentos diferentes|
|[04.5](../movimentos/README.md)|Separar abertura com bits altos, empacotamento gráfico e gravação de Int64|
|[04.6](../contrato/README.md)|Verificar reconversão em euros e dólares, bônus por gol e controles ocultos|
|[04.7](../emprestimo/README.md)|Confirmar marcador em outras imagens e ausência de Loan no híbrido|
|[04.8](../relacoes/README.md)|Examinar cancelamento, intensidade oculta e integridade do byte +5|
|[04.9](../lesoes/README.md)|Confirmar diferença de 16 bytes na 52395 em sessão e base clínica híbrida|
|[04.10](../identidade/README.md)|Comparar P+44/48/52/80 com P+280/284/288/316 no híbrido|
|[04.11](../hibridos/README.md)|Separar os dois conjuntos de CA, PA e reputações e as sete páginas acessíveis|
|[04.12](../coletivas/README.md)|Verificar último índice, falha parcial, reuso do objeto e contratos da origem|

A prioridade dinâmica é observar os endereços da identidade e da raiz clínica híbrida, depois as gravações indiretas de posições e os reenvios contratuais da clonagem. Para cada build e perfil, o registro deve distinguir estado inicial, ação, retorno de escrita, releitura e recarga de uma cópia de partida. A ausência de uma rota gráfica deve ser registrada separadamente de uma falha de persistência. O resultado atual encerra a auditoria estática. Efeitos reais no jogo, sequência de eventos WinForms e persistência permanecem sem homologação.

## Reprodução

Na raiz do projeto, o primeiro comando recebe a distribuição original e a raiz de FM2008.mapping. O segundo regenera as tabelas derivadas em diretório temporário, valida o catálogo editorial de achados e cruza as matrizes anteriores sem exigir binários.

```sh
python tools/consolidar_player.py --original /tmp/ref /tmp/fm
python tools/verificar_consolidacao.py
```
