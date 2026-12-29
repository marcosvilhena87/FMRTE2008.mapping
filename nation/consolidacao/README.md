# Fase 07.1 — Consolidação de Nation e Nations

**N+200 é a referência ao continente na imagem 52395.** A identificação agora se apoia nos tipos concretos das tabelas, no código que as instala e no resolvedor que recebe o endereço do campo. **N+248 é um byte serializado de função ainda desconhecida.** A aba de elenco o inclui numa leitura de quatro bytes porque interpreta o país como clube.

## Abrangência e contagem

A [matriz consolidada](funcional.csv) usa a chave build, RID e IL. As colunas principal e via_Club preservam as duas interpretações da mesma instrução. A tabela complementa a [matriz dos oito campos nacionais](../funcional.csv) e o [índice de métodos](../metodos.csv). O caso 540/007B é chamada de resolução de nome, com leituras físicas no auxiliar 980.

|Build|Marcador de seleção|Leituras|Gravações|Total|
|---|---|---:|---:|---:|
|44497|0158F37C|98|14|112|
|48774|015B66A4|98|14|112|
|52395|015CA554|98|14|112|
|52512|015CA564|98|14|112|
|Total||392|56|448|

Por perfil há 76 locais na [matriz principal](../operacoes.csv) e 37 na [carga de elenco](../elenco.csv). O RID 1053 em IL_00FA lê C+220 ou N+220 conforme o objeto recebido. É uma única instrução. A união resulta em 112 locais. Esta contagem cobre o escopo das duas matrizes da fase 07. Não representa acessos executados por clique nem inclui toda a implementação interna das ações de Player.

As 14 escritas são seis de NationInformation, seis de Stadium, uma de Player e uma de Coach. A página de detalhes chama 541 via 520 e pode chamar 1076 se houver estádio. As duas escritas de nacionalidade pertencem às páginas de pessoas. As divergências foram mantidas.

## Continente e identificação nativa

Os [descritores RTTI](rtti.csv) permitem reproduzir a identificação a partir das tabelas virtuais. Os [trechos nativos](nativo.csv) registram os bytes e endereços virtuais. A análise usa a imagem e os hashes descritos na [fase 07](../README.md). Deslocamentos após o sinal de soma são decimais.

|Gerenciador|Tipo da tabela|Vtable|Vetor indireto em +4|Vetor interno em +16|
|---|---|---|---|---|
|+24|DATABASE_TABLE de CONTINENT|01597158|01597380|01593684|
|+48|DATABASE_TABLE de NATION|01597188|015974E8|015937D4|

1. C57F69 chama C50B10. C50B29 instala a tabela de CONTINENT e C57F80 guarda o resultado em gerenciador+24. Os dois vetores têm RTTI de ponteiros para CONTINENT. O padrão se repete em C5810D e C58124 para NATION em +48. Os valores da tabela nacional e do vetor indireto correspondem à busca e ao cabeçalho do RID 505 na 52395.
2. A função virtual de NATION em CA68C0 entrega N+200 a C20B60. No ramo de resolução, C20B98 trata −1 como nulo. C20BA9 acessa gerenciador+24 e tabela+4, testa o tamanho e invoca o método virtual em +44. C20BBA substitui a referência. A identificação não depende de atribuir um nome a um número de continente.
3. No sentido inverso, CAA6AA lê D(N+200). Se houver objeto, CAA6B4 usa D(continente+24) para a saída. Caso contrário, usa −1. O acessor de ID em 01096C90 lê +20. A referência resolvida, o valor serializado e o ID são conceitos diferentes. O +24 do objeto e o +24 do gerenciador também são bases distintas.

O FMRTE não edita N+200. O seletor de UE usa +245. Os outros três executáveis nativos não foram homologados e nenhum endereço de continente foi extrapolado para eles.

## O byte em N+248

|Evidência|Resultado|
|---|---|
|CA98BB e CA98C4|Passam o endereço do campo a F44CE0, que pede um byte em F44CE6|
|CAA662 a CAA66D|Zeram EAX, leem AL e enviam o valor a F451A0, que pede um byte em F451A2|
|540 e 541|Acessam +247 e +249 separadamente, sem propriedade para +248|
|1053 IL_00A0|A rota Club lê os bytes +248 a +251 como MinimumAttend|

A busca pela codificação direta de 248 em quatro bytes little-endian na janela virtual de CA4CA0 inclusive a CAD500 exclusive encontrou somente os operandos CA98BD e CAA666. Essa verificação é limitada a uma janela e a um modo de endereçamento. Pode haver consumidores externos ou acessos indiretos. Os acessos observados não permitem decidir se é enumeração, máscara ou medida. Não foi atribuído significado por analogia com edições posteriores. Para resolver a semântica falta um consumidor ligado a uma regra identificável ou uma comparação controlada que isole o campo.

## Carregamento indevido como Club

O RID 110 cria clubPlayers em IL_09D7 ou IL_0BA3. O RID 116 recupera a chave do nó pai e chama 120 em IL_04A8. A chamada virtual de 120/0076 chega a 1138/0019, que cria Club por 1052. A referência obtida por 1000 é N quando T é uma seleção. A página não usa diretamente o vetor montado por Nation em 519.

|Leitura do editor|Interpretação como Club|Evidência na estrutura nacional|
|---|---|---|
|1053/0058, N+244, 4 bytes|Público médio|Reúne desenvolvimento, UE, importância e padrão da liga|
|1053/00A0, N+248, 4 bytes|Público mínimo|Inclui o byte em investigação e o fator econômico em +249|
|1022/0007 e 000E|Finanças|N+284 é serializado em quatro bytes. O editor usa o conteúdo como endereço antes de comparar o marcador|
|1056/001C|Vetor de filiações|N+308 é serializado em quatro bytes. A natureza de vetor de filiações não foi demonstrada|
|1056/0011|Quantidade de filiações|O editor toma o byte baixo em N+312. O jogo processa quatro bytes a partir dessa posição|

Os três últimos campos nacionais passam por F44D30 em CA90F8, CA8ECB e CA8EE1. O tamanho solicitado é quatro. Isso não implica que sejam ponteiros válidos para objetos de clube. 1056 constrói entradas somente para 1 a 199. 1024 depende da confirmação do marcador financeiro. A abertura da página não chama 1054. Não foi demonstrada gravação de dados institucionais por esse caminho.

Em memória sintética os bytes 01 02 03 11 em +244 tornam-se 0x11030201 e 55 0C 00 00 em +248 tornam-se 0x00000C55. Esses valores ilustram a sobreposição e não descrevem uma partida. A carga nacional aceita de 1 a 255 equipes. A carga por Club aceita de 1 a 199. Para as 56 quantidades de 200 a 255 as condições divergem. O tratamento do estádio nulo também diverge. Os comandos coletivos continuam sujeitos às [limitações do elenco](../../club/consolidacao/README.md).

## Categorias, IDs e índices

O [cruzamento de categorias](categorias.csv) contém o destino CIL dos 256 valores possíveis em cada build. As colunas nativas contêm apenas as seis comparações nacionais identificadas na 52395. Uma célula vazia não prova ausência de uma categoria no jogo.

|Código|Jogo na 52395|Editor|
|---|---|---|
|0|Principal no despacho geral|Nome sem sufixo|
|3|B|B|
|9, 10, 11, 18|Sub-23, Sub-21, Sub-19, Sub-20|Reconhecidos|
|12|Sub-18, comparação C7EE06|Desconhecida em 1138/0201|
|13|Sem correspondência nos seis modelos nacionais|C|
|1|Reservas comprovadas para clubes apenas|Desconhecida|

O editor usa sete caminhos específicos e um destino padrão para 249 valores. 1138/0262 escolhe inicialmente o índice local zero, sem conferir o tipo.

* 997/0018 entrega D(T+20). A busca modal 487 chama 984 e filtra o primeiro resultado por 1004. 507/0018, 510/0007 e 540/0045 entregam D(N+20). A igualdade dos dois valores não é requisito.
* O índice global i em LT seleciona T por 999. 110/003F–0046 converte o índice recebido em texto para a chave do nó. 1003 procura o próprio T. 1002 compara D(T+56) com N e devolve a primeira correspondência pesquisada. A volta de N para T pode selecionar outra categoria do mesmo país.
* O índice em LN, obtido por 515, pertence a outra lista. 169/0045 pode repassá-lo ao ramo nacional de 110, que usa LT. 588 não tem chamador direto identificado. Não se assume que essa rota esteja ativa. O índice local j do elenco pertence ao vetor D(N+104) e não identifica um registro global.

## Nacionalidade do jogador-técnico

A [matriz por subtipo](nacionalidade.csv) cobre cinco caminhos de modelo em cada build. Em 747/01AE–01B4 o tipo 1 seleciona a rota híbrida. 747/0002 preserva o argumento recebido. 749/011D recupera a mesma base para a escrita final.

|Modelo|Base|Leitura|Escrita|Desvio|
|---|---|---|---|---:|
|Player comum|ACTUAL_PLAYER|747/0250, +316|749/012E, +316|0|
|Player híbrido|PERSON|747/0206, +80|749/012E, +316|236|
|Coach comum, híbrido e humano|PERSON|1232/029A, +80|1233/0093, +80|0|

Na [hierarquia 52395](../../player/hibridos/heranca.csv), PERSON começa em +236 para o jogador comum e +292 para o híbrido. Na origem do objeto completo, o comum usa 236 + 80 = 316. No híbrido, o endereço esperado pela leitura é 292 + 80 = 372 e o destino de 749 é 292 + 316 = 608. O desvio não é uma diferença de 236 entre as duas classes nativas. É o efeito de usar o deslocamento do jogador comum sobre uma base já ajustada. A finalidade da região em +608 não foi determinada. O teste sintético demonstra o desencontro, sem afirmar dano observado em partidas.

## Reprodução

Na raiz, com os arquivos externos da fase 07 e as tabelas das fases anteriores, execute

```sh
python tools/consolidar_nation.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_consolidacao_nation.py
```

A geração confere os 195 métodos e a imagem nativa por hash, verifica instruções, segue RTTI e reconcilia os locais de acesso. O teste offline regenera os CSV independentes dos executáveis, interpreta os trechos de nacionalidade em memória sintética e verifica categorias, sobreposições e limites. As conclusões de execução permanecem restritas aos testes sintéticos. Nenhuma correção foi aplicada ao editor.
