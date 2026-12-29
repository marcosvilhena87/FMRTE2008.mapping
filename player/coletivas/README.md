# Fase 04.12 — Operações coletivas e centro de clonagem

Os três botões de alteração do elenco e a clonagem convergem em Player.savePlayer (749). Uma ação de interface pode reenviar dezenas de valores carregados anteriormente. Na clonagem, parte das gravações continua apontando para a origem. A seleção das 15 caixas controla valores, sem desativar os respectivos gravadores.

## Evidência

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A investigação confere 189 métodos e 9.617 instruções com o executável. [Métodos](metodos.csv) remete pelo RID a [CIL 0](cil0.csv) ou [CIL 1](cil1.csv). O par RID e IL identifica cada instrução. [Chamadas](chamadas.csv) contém 882 referências MethodDef, incluindo registros de delegados. O alvo estático de callvirt pode diferir do método executado. [Eventos](eventos.csv) documenta dez vínculos. [Idiomas](idiomas.csv) conserva os textos PT e EN, inclusive grafias originais.

## Seleção e listagem

116 abre 120, que cria 1137 e chama virtualmente 4, implementado por 1138. O clube carrega as listas em 1053. A seleção nacional também instancia 1077 por 519, o que por si só não demonstra acesso aos mesmos botões. 1138 monta as opções por tipo e seleciona a primeira se houver itens. Os [quatro perfis](perfis.csv) usam o mesmo esquema de equipe.

|Origem|Leitura em 1078|Finalidade|
|---|---|---|
|Equipe +60|IL_0008, byte|Tipo|
|Equipe +184|IL_0019, byte|N jogadores|
|Equipe +180|IL_0036, 4 bytes|Vetor V|
|V + 4i|IL_004E, 4 bytes|Ponteiro P do candidato|

1078 retorna se N for zero. Para N positivo aloca N posições antes do teste N >= 200, que interrompe o preenchimento. Para 1 a 199 percorre todos os índices. 787 exige o marcador OffsetPlayer na primeira palavra. Uma rejeição deixa a posição nula. 744 carrega Player de tipo 0, sem resolução especial de híbridos.

1141 limpa a grade, ignora entradas nulas em IL_005F e percorre até i < N em IL_02DC. Prefere nome comum e usa primeiro nome e sobrenome como alternativa. 1142 envia a linha atual e 1143 envia todas as linhas da grade para listItems com o código 112 ('p'). Ambos usam 772, que percorre a lista global até tamanho−1 exclusivo e pode devolver −1. Listar não grava no jogo. A lista do centro de clonagem é outra coleção.

## Alterações coletivas

[Comandos](comandos.csv) liga cada constante ao setter e à instrução de chamada. Os três eventos validam seleção diferente de −1, coleção e vetor. Percorrem o vetor da equipe selecionada, independentemente das linhas destacadas.

|Botão e RID|Alteração solicitada|Chamada a 749|
|---|---|---|
|Curar Equipa 1144|IsInjured = false via 718|IL_0085|
|Rem. Suspensões 1145|IsBaned = false via 720|IL_0085|
|Inspirar Equipa 1146|Happiness = 100, Unhappy = 0, Fitness = 10000, Morale = 100, MatchEx = 10000|IL_013F|

Os testes em 1144/1145 IL_00AF e 1146 IL_0169 usam i < N−1. Com um jogador não há chamada. Com 23 jogadores válidos, são 22 chamadas. O último índice pode conter um jogador exibido na grade. Uma lacuna anterior pode interromper o lote por referência nula. Inspirar acessa Contract antes de Information, sem guarda de contrato nulo. Nenhum dos três manipuladores contém recuperação local por jogador ou reversão dos anteriores.

Curar apenas solicita a remoção da lesão. 718 e 720 só zeram um estado ativo. 749 testa novamente os marcadores em B+24 e B+12 com B obtido em P+48 antes de escrever em B+32 e B+20. Consultar a [divergência nativa dos marcadores](../lesoes/README.md). Inspirar recupera condição e ritmo, sem zerar Jadeness nem solicitar remoção clínica. Os cinco valores chegam a C+48, C+40, P+8, P+72 e P+10, respectivamente. C é o contrato do jogador.

## Centro de clonagem

110 IL_092E cria o nó cloneCenter no ramo comum. 116 IL_02F1 encaminha a 121. O controle 1079 recebe load virtual em 1083, que resolve o índice e cria currentP com 744. 1080 limpa os destinos, usa Value para exibição e Key para índice. 1081 inclui as 15 opções desmarcadas. 1082 carrega a tradução. A chave 5016 indica explicitamente exclusões.

1084 abre a pesquisa em modo 4. Somente o retorno 1 prossegue. O objeto retornado é convertido em Int32. 773 busca o índice comparando com 781, que acrescenta o ajuste de pessoa ao ponteiro comum. A busca exclui o último índice global e pode entregar −1 a 769 sem guarda. A pesquisa por pessoas não assegura que um híbrido tenha correspondência válida. Ver [híbridos](../hibridos/README.md).

O nome comum vazio aciona a composição do nome completo. Contains compara o par índice e texto. Um nome alterado pode produzir outro par para o mesmo índice. Não existe veto explícito à própria origem. 1086 remove apenas o índice selecionado se diferente de −1. 1085 percorre todos os itens, inclusive o último, sem depender da seleção visual.

### Sequência de 1085

1. IL_002B resolve o destino por índice. IL_0032 e IL_0039 constroem dois Players com 744. IL_0040 substitui a primeira referência local pela segunda.
2. IL_0042–0047 coloca o próprio currentP no local 3. IL_004F altera o ponteiro desse objeto. O setter 722 apenas atribui o campo.
3. IL_0076, 009D, 00C4 e 00EB redirecionam Attributes, Personality, Information e Positions para os endereços do destino. IL_00F7 adota Relations do destino. 749 não chama o gravador de relações.
4. IL_0102 percorre CheckedIndices. IL_0127 seleciona o bloco que repõe os valores do destino antes de salvar. [Exclusões](exclusoes.csv) fornece os limites de cada bloco e todas as atribuições.
5. IL_0304 chama 749 uma vez por item. IL_030B avança o enumerador. Os dois finally liberam enumeradores. IL_032C–0348 mostra sucesso mesmo em lista vazia. O tratamento em IL_034B informa a exceção e encerra o lote, sem desfazer escritas anteriores.

|Índice|Grupo preservado quando marcado|Campos de memória associados|
|---|---|---:|
|0|Primeiro nome e sobrenome|2|
|1|Nome comum|1|
|2|Nacionalidade|1|
|3|Nascimento|2|
|4|Personalidade|8|
|5|Atributos|54|
|6|Posições|25|
|7 e 8|Valor e preço exigido|2|
|9 e 10|Jogos e gols internacionais|2|
|11 e 12|Jogos e gols sub-21|2|
|13 e 14|Altura e peso|2|

São 101 campos cobertos. A nacionalidade repõe NationID e NationPointer em memória gerenciada, mas 749 escreve somente o ponteiro. O ID do jogador não integra as escritas. A troca de referências de nome não cria textos nas tabelas compartilhadas.

### Efeitos mesmo com todas as caixas marcadas

Dos 113 pontos potenciais de escrita no destino, 12 não têm exclusão. São CA, PA, três reputações, condição, ritmo, cansaço, moral, movimentos preferidos e os dois bytes clínicos condicionados aos marcadores. A operação sobre movimentos passa por PlayerInfo e não exige reconstrução pelos 48 controles. Mesmo ao preservar posições, 845 grava centro e direita nos offsets opostos aos lidos por 844. Essa inversão também alcança as ações coletivas.

Contract e Loan não são redirecionados. Se presentes, os objetos da origem continuam recebendo chamadas em 749 IL_00CF e IL_00BC. O despacho virtual usa 357 para contrato e 364 para empréstimo. São até 12 e 6 reenvios aos endereços da origem por destino. Isso pode sobrescrever alterações posteriores à carga. Não se trata de evidência de transferência de vínculo ou de dano observado.

**Reutilização da origem.** Simulação com S como origem e A como único destino preservou os 15 grupos de A. Mantendo o controle aberto, a simulação substituiu a lista por B e desmarcou tudo. B recebeu valores de A, incluindo nome comum, peso e atributos, pois currentP já havia sido alterado. Com a mesma máscara durante um lote, os grupos excluídos são repostos a cada destino. O cenário de contaminação demonstrado depende da mudança de opções sem recarregar S.

## Como auditar e reproduzir

[Gravações](gravacoes.csv) contém 131 pares de leitura e escrita por perfil, totalizando 524 pares. Cada linha cruza os mapas anteriores com a chamada CIL, a largura, a condição, as três ações, o índice de exclusão e o alvo na clonagem. Reenvio indica ausência de setter específico no botão. Uma exclusão vazia significa ausência de opção. Os endereços são relativos ao objeto de cada lado. A é a base comum de posições e atributos obtida em P+200 na 44497 e P+204 nas demais. S na matriz é a base da personalidade obtida em P+440. L é o empréstimo. Ver [contrato](../contrato/README.md) e [empréstimo](../emprestimo/README.md).

Os totais contam pontos possíveis, incluindo guardas e caminhos opcionais. Não são contagens de alterações efetivas. 749 processa estado clínico, personalidade, informações, posições, atributos, empréstimo, contrato e identidade nessa ordem. Os auxiliares de escrita têm retorno descartado por pop. A mensagem de sucesso não comprova persistência. A matriz limita-se aos campos regraváveis e não contabiliza cada leitura de navegação.

```sh
python tools/coletivas.py --original /tmp/ref /tmp/fm
python tools/verificar_coletivas.py
```

Use a distribuição original e a raiz do FM2008.mapping como argumentos do extrator. O verificador funciona sobre o inventário local, reproduz os CSV técnicos e executa simbolicamente as atribuições de 1085 com propriedades simplificadas. Testa as 32.768 máscaras, a reutilização da origem, 768 limites de laços e os endereços nas quatro builds. Não emula a interface, o processo externo ou o CLR completo. Não houve teste em partida nem correção do comportamento original.
