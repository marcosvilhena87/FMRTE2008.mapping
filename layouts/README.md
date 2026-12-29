# Fase 11.6 — Compatibilidade dos layouts

A [matriz de 725 locais](compatibilidade.csv) reúne as quatro expressões de endereço por RID decimal e IL hexadecimal. As builds 52395 e 52512 compartilham muitos valores, mas usam marcadores diferentes para seleção nacional, técnico, híbrido e treinador humano. A imagem 52395 permite comprovar a classe e a posição da tabela no objeto. A mesma atribuição nas demais builds depende de confirmação independente.

|Build|CIL do editor|Imagem nativa conferida nesta fase|Atributos comum / híbrido|
|---|---|---|---|
|44497|sim|pendente|D(P+200) / D(P−92)|
|48774|sim|pendente|D(P+204) / D(P−88)|
|52395|sim|sim, nos recortes abaixo|D(P+204) / D(P−88)|
|52512|sim|pendente|D(P+204) / D(P−88)|

D lê quatro bytes. P é a referência que o editor recebeu e varia conforme o subtipo. Somente 17 locais mudam a expressão ou a seleção de ramo. Uma mudança de raiz repercute nos campos dependentes mesmo quando o deslocamento final coincide. Para distinguir métodos sem caminho de ramos desativados e consultar argumentos, use a mesma chave em [operações](../operacoes/README.md). O estado potencial não garante que haja uma instância válida.

## Inventário e seleção

* [Constantes e layout explícito](metadados.csv) contém 69 constantes Int32 e três posições da união de informações de processador. O DWORD em zero compartilha espaço com duas palavras em zero e dois. A sobreposição é explícita na interoperabilidade.
* [Parte 1](numeros_1.csv), [parte 2](numeros_2.csv) e [parte 3](numeros_3.csv) preservam as 9.853 ocorrências de ldc numérico, inclusive repetições, máscaras, índices e valores da interface. O opcode conserva o tipo da carga. O escopo exclui strings e valores calculados. Um inteiro grande isolado não identifica um endereço.
* [Offsets](offsets.csv) cruza tokens, tipo da variável de configuração, locais de acesso e valores de abertura. Dos 320 campos, 304 são comuns, 13 variam, dois só têm atribuição alternativa e um não recebe valor. A largura da variável que guarda o deslocamento pode diferir da largura transferida pelo serviço. As colunas R e W contam referências ao campo estático.
* [Seletores](seletores.csv) registra 36 ramos de nove métodos. A [comparação por inicializador](../memoria/comparacao.csv) preserva 359 combinações de seletor e campo. OffsetClubsList e OffsetNationsList dependem dos inicializadores alternativos. Em 969/0077 a 52395 retorna −1. O carregamento por Teams tem outra rota. O RID 758 devolve uma raiz direta, enquanto 1098 e 1099 usam endereços de tela e data. O valor −1 não é uma VA.
* Dezesseis offsets não têm leitura direta. OffsetPlayerNationPtr também não tem atribuição. Os outros quinze incluem GoalBonus, dois campos de nascimento, os oito de personalidade da comissão e OffsetCoachRelationsPTR. A ausência de acesso ao símbolo não prova ausência da função. Por exemplo, 1232/0106 usa diretamente +208 e a personalidade reutiliza os campos compartilhados.

## Endereços e tabelas virtuais

[Marcadores](marcadores.csv) registra os onze valores absolutos variáveis da abertura. Nove coincidem com inícios de tabelas confirmadas na 52395. No caso clínico, a localização da tabela vem do [mapa nativo](../player/lesoes/nativo.csv). O verificador subtrai 16 dos dois marcadores e valida as classes pelo RTTI.

|Campo|52395|52512|Classe confirmada na 52395|Posição da tabela no objeto|
|---|---|---|---|---:|
|OffsetNation|0x15CA554|0x15CA564|NATIONAL_TEAM|0|
|OffsetStaff|0x15B06E4|0x15B06F4|ACTUAL_NON_PLAYER|52|
|OffsetPlayerStaff|0x15E9CDC|0x15E9CEC|ACTUAL_PLAYER_AND_NON_PLAYER|292|
|OffsetGamer|0x15AE024|0x15AE034|HUMAN_NON_PLAYER|668|

O acréscimo de 16 entre versões vale para estes quatro campos. Já lesão e suspensão permanecem em 0x15E9858 e 0x15E9894 nas duas 8.0.2. Na própria 52395, as tabelas começam em 0x15E9848 e 0x15E9884. Essa diferença interna não autoriza aplicar uma correção global de 16.

As [118 tabelas](tabelas.csv) e [cinco verificações adicionais](tabelas_complementares.csv) somam 122 VAs distintas. A tabela de COMP reaparece pelo seletor 293. Os seletores 1175, 996, 293 e 505 identificam DATABASE_TABLE de PERSON, TEAM_BASE, COMP e NATION. Seus vetores DEL_STEP_ARRAY têm marcadores próprios. OffsetClub identifica TEAM, não o objeto CLUB. As [310 entradas de herança](heranca.csv) conservam índice, pai, PMD e descritor. O verificador lê as tabelas, os nomes de classe e os PMDs da imagem e confere [192 janelas](janelas.csv) dos mapas anteriores. As relações de parentesco e as interpretações semânticas vêm desses mapas.

## Bases, alinhamento e campos compartilhados

Na 52395 o híbrido começa em O. ACTUAL_PLAYER começa em O, ACTUAL_NON_PLAYER em Q = O+232, PERSON em P = O+292 e ACTUAL_PERSON em O+328. A tabela de bases virtuais 0x15EA338 fornece 288 e 324 relativos a O+4. Quatro caminhos de herança chegam ao mesmo PERSON. No jogador comum, a referência do editor é O e PERSON fica em O+236. Ver [descritores e hierarquia](../player/hibridos/README.md).

A [normalização de 50 comparações](bases52395.csv) cruza o mesmo token gerenciado, sentido e largura em endereços diretos. Há 28 equivalências pela raiz PLAYER, 17 por PERSON e cinco exceções.

* O ID preliminar 747/007C usa +256 nos dois perfis. No híbrido isso dá O+548. O acesso posterior 747/01BE usa P+20, equivalente ao ID do jogador comum em PERSON+20.
* Em 749/00E6, 00FE, 0116 e 012E os destinos híbridos são O+572, +576, +580 e +608. As leituras de primeiro nome, sobrenome, nome comum e país são O+336, +340, +344 e +372. O desvio é +236. O conteúdo eventualmente atingido não foi observado em execução.
* Em 715/0117 e 716/016E o Int64 de movimentos fica em P−84, portanto O+208. O resto quatro em relação a P desaparece em relação a O. Não se conhece o alinhamento absoluto da alocação em partida.
* Os cinco [pares de habilidades e reputações](../coach/consolidacao/nativo.csv) por subtipo tiveram os slots de leitura e gravação conferidos. P−Q vale 60 no híbrido. O editor lê oito bytes adiante dos cinco campos nativos e 1233 omite a escrita desses campos no híbrido. O desvio é zero nos outros dois perfis.

[Intervalos](intervalos.csv) reúne 4.292 registros por perfil, base, local e cadeia, com início inclusivo e limite exclusivo. Abrange 294 locais R e os 262 W. As [169 leituras restantes](auxiliares.csv) conservam as expressões locais da fase anterior, sem inferir uma base de entidade para pesquisa, texto ou resolução. O resto é relativo à base simbólica. Em bases indiretas a posição real depende do ponteiro lido.

[Interseções](sobreposicoes.csv) compara somente perfil, build e base idênticos e exclui o mesmo token no mesmo intervalo. Por build há 33 coincidências de campos gerenciados diferentes do híbrido e quatro cruzamentos MAC/MAD. As 148 interseções são exatas. Não se excluem colisões entre bases distintas em execução. A [moral do clube](multiplos.csv) reúne duas leituras e uma gravação no mesmo campo de dois bytes em D(T+56)+232.

## Limites da comparação nativa

|Domínio|Resultado|Evidência|
|---|---|---|
|Player|Posições e atributos compartilham base. 844 e 845 trocam +48 e +49. P+48 também é interpretado como raiz clínica no híbrido.|[Pares](../operacoes/divergencias.csv)|
|Contrato e relações|D(P+396) ou D(P+160) leva ao cabeçalho contratual. Relações usam D(P+444) ou D(P+208), com passo de oito. A igualdade da expressão depende da instância.|[Cadeias](../operacoes/pares.csv)|
|Club|F+72 tem quatro bytes nativos e o editor toca um. F+192 não tem gravação correspondente.|[Finanças](../club/consolidacao/README.md)|
|Nation|N+200 referencia continente. N+248 é um byte serializado com significado ainda aberto.|[Nacionalidade e seleções](../nation/consolidacao/README.md)|
|Standing|Linha de 80 bytes. Gols em +26 e +28 ocupam dois bytes cada e o editor transfere um. A primeira fase não representa todas as competições.|[Larguras](../league/consolidacao/larguras.csv)|

## Reprodução

Execute na raiz com Python sem otimização. O [verificador](../tools/auditar_layouts.py) compara os CSVs byte a byte. Para reconstruí-los acrescente --gerar. Os executáveis permanecem externos ao repositório.

```sh
python tools/auditar_operacoes.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
python tools/auditar_layouts.py CAMINHO_FM_EXE_52395 DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
```

O [editor](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de) tem SHA-256 e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07. A imagem PE32 fornecida tem SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d e base preferencial 0x400000. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foi necessário apenas o leitor CIL com suas dependências. A análise é estática. Nenhuma alteração foi aplicada ao editor ou ao jogo. Faltam as imagens nativas das outras três builds e testes em partida para homologar efeitos reais.
