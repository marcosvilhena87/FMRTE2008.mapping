# Fase 05.1 — Consolidação da comissão técnica

**Na imagem 8.0.2.52395, as cinco leituras técnicas de Coach para o jogador-técnico estão oito bytes adiante dos campos acessados pelo jogo.** O deslocamento foi verificado nas funções nativas de leitura e de escrita. Os 40 atributos de CoachAttributes usam outro ponteiro, corretamente alinhado nos três casos. O FMRTE original foi preservado.

## Prova do desvio

O é o início do objeto completo, Q o subobjeto ACTUAL_NON_PLAYER e P a base PERSON passada ao editor. A [hierarquia](../heranca.csv) e os [localizadores das tabelas](../tabelas.csv) permitem calcular P−Q. Os endereços virtuais se referem à base preferencial 0x00400000.

|Tipo|Q−O|P−O|P−Q|Tabela de Q|Ponteiro T|
|---|---:|---:|---:|---|---|
|0 comum|0|52|52|0x015B09CC|D(P−8)|
|1 híbrido|232|292|60|0x015E9FC4|D(P−16)|
|2 humano|0|668|668|0x015AE30C|D(P−624)|

D indica uma leitura de quatro bytes. O construtor híbrido prepara Q em 0xD2A7D2 e chama 0xCE5AB0 em 0xD2A7E3. O humano chama o mesmo construtor em 0xCDC451. Ele inicializa cinco palavras consecutivas em Q+8 a Q+16. A distinção entre palavras, bytes e valores de quatro bytes é confirmada nas [instruções nativas](instrucoes_nativas.csv).

As três tabelas de Q apontam para as mesmas cinco rotinas de leitura nos índices 1 a 5 e para as mesmas rotinas de escrita nos índices 51 a 55. A identificação semântica usa a correspondência com Coach comum e humano, a ordem dos acessores e as larguras. Os nomes dos campos são os do editor. [Nativo](nativo.csv) registra as funções, uma instrução de gravação por função, deslocamentos, RID 1232 e eventual gravação por 1233. Os índices começam em zero.

|Campo técnico|Índices R/W|Leitor nativo|Posição em Q|Posição em P híbrido|FMRTE híbrido|IL de 1232|
|---|---|---|---:|---:|---:|---|
|Reputação local|5/55|0x104F890|+8|−52|−44|0067|
|Reputação atual|4/54|0xCDB3F0|+10|−50|−42|0079|
|Reputação mundial|3/53|0xCDB3E0|+12|−48|−40|008B|
|CA|1/51|0xCDB3C0|+14|−46|−38|0043|
|PA|2/52|0xCDB3D0|+16|−44|−36|0055|

O editor reutiliza os cinco deslocamentos relativos a P do tipo 0 no tipo 1. Por exemplo, P−38 equivale a Q+14 no comum e Q+22 no híbrido. O campo de CA técnica permanece em Q+14 segundo o mesmo leitor virtual nos três subtipos. A diferença afeta a leitura da seguinte forma.

* HomeRep lê Q+16, a PA técnica.
* CurRep lê em conjunto Q+18 e Q+19. WorldRep lê Q+20 e Q+21. O jogo possui leitores de bytes separados nos índices 37, 48, 49 e 50.
* CA lê Q+22 e Q+23. Não foi determinado o significado desse par. PA lê a metade inferior do valor de quatro bytes inicializado em Q+24. Não foi atribuída semântica a esse valor.

O índice 8 das três tabelas retorna D(Q+44). O editor chega ao mesmo ponto para T nos três tipos. Aplicar o ajuste de oito bytes a todos os campos deslocaria um acesso atualmente simétrico.

**Consequência para o usuário.** 1233/0131 envia o híbrido a 02C4 depois de regravar componentes e dados comuns. Nenhuma das cinco palavras técnicas recebe escrita por esse ramo. 196 altera CA e PA em currentS, mas salvar o perfil híbrido não persiste essas duas alterações por Coach. A página pessoal híbrida usa Player. O problema não demonstra que a interface exiba os cinco valores técnicos incorretos nem que os grave sobre outros campos.

## Validação cruzada com Player

As tabelas primárias de ACTUAL_PLAYER e do híbrido apontam para leitores de jogador em O+14, +16, +18, +20 e +22. Para PA foi verificado o caminho direto com argumento zero de 0xCAE910. A correspondência do híbrido com PlayerInfo é P−278, −276, −274, −272 e −270, separada das posições técnicas de Q. Em 52395, por exemplo, CA de jogador está em O+20, CA técnica em O+246 e a leitura de CA técnica do editor em O+254.

O [cruzamento de fases](cruzamento.csv) confere 85 entradas por build nos dois inventários, incluindo 16 de Coach, 40 atributos, oito de personalidade, 14 de contrato e sete de relações. A comparação usa endereço, largura, RID e IL e exclui as quatro raízes auxiliares. O [compartilhamento](compartilhamento.csv) compara os modelos do mesmo híbrido em 38 campos por build.

|Resultado por build|Quantidade|Interpretação|
|---|---:|---|
|Coincidência|29|ID, seis dados pessoais, oito bytes de personalidade e 14 campos contratuais|
|Escrita distinta|4|Três nomes e país. Coach repete a leitura. Player acrescenta 236 bytes|
|Conjuntos distintos|5|Habilidades e reputações de jogador e de técnico|

A personalidade usa D(P+204). Os modelos criam instâncias independentes e podem reenviar dados antigos. O contrato passa por D(P+160) e uma segunda desreferência se válida. Há 14 leituras e 12 escritas quando carregado. A relação usa D(P+208) pelo técnico comum ou por Player no híbrido. O humano fica sem coleção. 1233 não salva relações. O caminho de gravação é 1155, 1152, 557 e 1332.

## Matriz funcional e revisão dos controles

Filtre [funcional.csv](funcional.csv) por build e tipo. Há 17 linhas por técnico comum ou humano e 20 por híbrido, incluindo ausências e rotas compartilhadas. Cada linha aponta para RIDs de evidência e, quando aplicável, para os [15 achados](achados.csv). As linhas não representam funcionalidades exclusivas nem execução em partida.

Os [504 registros de controles](controles.csv) associam 40 propriedades a cada uma das 12 combinações e seis adicionais ao humano em cada build. Os 25 atributos diretos usam 210. Os 15 escalados usam 189 e multiplicador global. O getter divide por inteiro, portanto um byte 99 pode virar 95 após reenvio na escala de cinco. Os [sete perfis](../perfis.csv) aplicam literais fixos. Consultar também [42 combinações](../efeito_perfis.csv) e [eventos](../eventos.csv).

|Humano|P|Controle|Validação|
|---|---:|---|---|
|FinancialControl|−32|txtFinancControl|248|
|SquadDiscipline|−31|txtSquadDiscp|248|
|Loaylty|−30|txtClubPlayerLoyalty|248|
|TacticalConsitency|−29|txtTacConsitency|248|
|DomesticPlayerBias|−28|txtDomesticPlayers|248|
|HandsOnAproach|−27|txtHandsOnAproach|248|

Os seis campos são bytes diretos. A faixa gráfica é 1–20. Loaylty e Loyalty pertencem a estruturas diferentes. 263 oculta os seis controles nos outros tipos, embora configure os vínculos. A transferência pela memória ocorre somente no tipo 2.

### Indexação e busca

1176 guarda índices originais em coachsIndexs e exclui a última posição do vetor. 1177 distingue os três marcadores e retorna −1 para o desconhecido. 1184 retorna a primeira correspondência de ID. 1185 pesquisa prefixos. A consulta simples considera primeiro nome, sobrenome e nome comum. Na consulta composta, o primeiro termo compatível com o primeiro nome muda o estado do laço. Cada termo posterior compatível com o sobrenome pode adicionar outra cópia. Não há remoção de termos vazios no Split observado.

No interpretador, a pessoa fictícia Rui Silva, de nome comum Ruca, foi encontrada uma vez por “Ruc” e duas vezes por “ru s si” ou por “ru  si” com dois espaços. “sil ru” não retornou essa pessoa. O teste usa ASCII e substitui os serviços de string do CLR. Não prova a apresentação final pela janela, nem o tratamento de caracteres especiais. O índice final pode ser sentinela, hipótese que requer uma lista real.

## Cobertura e homologação

A [cobertura](cobertura.csv) registra os 1.421 métodos do editor. As marcações de núcleo, tela e consumidor podem se sobrepor. O critério de referência direta inclui tokens TypeDef, FieldDef e MethodDef. Não pressupõe cobertura por reflexão. As [listagens de 05](../metodos.csv) foram confrontadas com o inventário CIL e o executável original.

|Conjunto|Métodos|Instruções|
|---|---:|---:|
|Persons, Coach e CoachAttributes|151|3.018|
|Duas telas técnicas completas|56|10.906|
|Consumidores externos diretos|28|5.880|
|União obrigatória sem duplicação|226|18.580|
|Recorte anterior conferido|398|26.384|
|[Complemento desta matriz](complemento.csv)|11|1.326|
|Total consolidado|409|27.710|

Os 226 métodos da união estão integralmente representados. A coluna fase05 indica o recorte anterior. Os 11 RIDs complementares tratam navegação e edição pelo componente jogador. As [2.000 operações de memória](../auditoria.csv) continuam com 1.064 leituras e 936 escritas projetadas. Os cinco desvios de leitura não aparecem como pares assimétricos porque não existe escrita híbrida correspondente.

A [fonte primária e as imagens](../README.md) seguem as da Fase 05. O verificador de consolidação regenera localmente as matrizes derivadas sem os binários e verifica as conclusões armazenadas. Para repetir a conferência nativa e CIL, use o primeiro comando com os binários indicados. O segundo executa os testes do núcleo e o terceiro valida a consolidação.

```sh
python tools/consolidar_coach.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_coach.py
python tools/verificar_consolidacao_coach.py
```

Foram exercitados 5.460 vetores de tamanho zero a cinco nas quatro builds e 44 buscas sintéticas. A prova nativa do desvio vale para a imagem 52395. As demais versões compartilham a aritmética CIL. Faltam as três imagens para verificar os mesmos acessores e a disposição real das bases. A sequência dos eventos WinForms, os valores de Q+22 a Q+25 em partida e a persistência após recarga seguem sem homologação. Não houve edição de executáveis ou de partidas.
