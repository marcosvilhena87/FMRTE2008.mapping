# Fase 04.11 — Jogadores-técnicos

O editor reconhece o híbrido pelo marcador de PERSON e passa o mesmo endereço P a dois modelos gerenciados. A herança múltipla pertence ao jogo. A escolha do construtor do editor determina se um deslocamento é válido. Mesmo quando a leitura coincide, o salvamento pode escolher outra base.

## Evidência e limites

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

Foram cruzadas as matrizes das etapas anteriores com os corpos CIL. A análise nativa usa o fm.exe fornecido, 8.0.2.52395, PE32, base preferencial 0x400000, SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d. Os endereços virtuais abaixo pertencem a essa imagem. As outras três builds têm evidência do editor. Faltam as imagens nativas correspondentes para comprovar a mesma hierarquia. Não houve execução em partida, escrita no jogo ou distribuição dos executáveis.

## Objeto nativo na 52395

Em [heranca.csv](heranca.csv), índice e pai distinguem 103 entradas de descritores de base nas quatro hierarquias. Das 47 entradas do híbrido, várias representam caminhos até a mesma base. O é o início de ACTUAL_PLAYER_AND_NON_PLAYER. Os ramos diretos são ACTUAL_PLAYER com PLAYER em O e ACTUAL_NON_PLAYER com NON_PLAYER em O+232. Quatro caminhos alcançam PERSON em P = O+292. Dois alcançam ACTUAL_PERSON em O+328.

A referência em 0xD2A785 identifica a tabela de bases virtuais 0x015EA338 associada a O+4. Os descritores PMD (0,4,4) e (0,4,8) selecionam entradas relativas a esse ponto. Somar 4 a 288 e 324 recupera 292 e 328. O localizador de cada tabela de funções virtuais fornece uma verificação independente. Fora do híbrido, PERSON fica a +236 no jogador comum e +52 no técnico comum. Aplicar esses ajustes ao híbrido desloca a origem.

|Offset em O|Tabela virtual do híbrido|
|---:|---|
|0|0x015EA0D4|
|232|0x015E9FC4|
|292|0x015E9CDC|
|296|0x015E9CCC|
|300|0x015E9CA4|
|304|0x015E9C98|
|308|0x015E9C70|
|328|0x015E9C64|

[Tabelas](tabelas.csv) registra 27 tabelas, localizadores, hierarquias e primeira função. O marcador decimal 22977756 equivale a 0x015E9CDC. A tabela em O não serve para esse teste.

## Resolução pelo editor

D(x) indica leitura de ponteiro de quatro bytes. Os deslocamentos são decimais. Os números de método são RIDs de MethodDef. O RID 1175 inicializa os perfis, 1183 lê o marcador em P e 1177 compara OffsetPlayerStaff em IL_0023 para obter o subtipo 1.

|Build|Marcador híbrido|A de jogador híbrido|A de jogador comum com origem J|
|---|---:|---|---|
|44497|22721572|D(P−92)|D(J+200)|
|48774|22882132|D(P−88)|D(J+204)|
|52395|22977756|D(P−88)|D(J+204)|
|52512|22977772|D(P−88)|D(J+204)|

[Perfis](perfis.csv) inclui os inicializadores e marcadores clínicos. A diferença de 292 é constante na aritmética do editor. A confirmação física de O é específica da 52395.

## Campos, consumidores e efeitos

- **Identidade**. 747 lê provisoriamente P+256 e depois P+20. Coach também usa +20. Primeiro nome, sobrenome, nome comum e nacionalidade são referências em +44, +48, +52 e +80. 1233 repete esses offsets. 749 escreve +280, +284, +288 e +316, inclusive sem alteração deliberada dos nomes. O acréscimo de 236 corresponde ao ajuste do jogador comum. Ver [cadeias de nomes](../identidade/cadeias.csv).
- **PlayerInfo**. Na [comparação dos 20 campos](comparacao.csv), 14 seguem o ajuste de 292. Condição, ritmo e cansaço ficam em −284, −282 e −280. Reputações local, atual e mundial em −278, −276 e −274. CA e PA em −272 e −270. Peso e altura em −264 e −262. Valor e preço pedido em −256 e −252. Moral em −220. Movimentos ocupam −84 a −77. A reconstrução pelos 48 controles pode perder os 16 bits superiores.
- **Dados comuns**. Os outros seis campos seguem o ajuste de 236. Ambos os modelos usam dia/mês e ano em +72 e +74, jogos principais e inferiores em +91 e +92 e gols em +93 e +94. As constantes OffsetPlayerCoachAnoNasc e OffsetPlayerCoachDiaNasc apontam para −278, coincidente com reputação local. Nenhum carregamento ldsfld dessas constantes foi encontrado no recorte.
- **Habilidades de técnico**. 1232 lê CA, PA e as três reputações em −38, −36, −44, −42 e −40, nas instruções IL_0043, IL_0055, IL_0067, IL_0079 e IL_008B. Em 1233, o switch IL_0131 do subtipo 1 leva a IL_02C4, ret. Os cinco valores ficam sem escrita, embora dados comuns e atributos técnicos tenham caminho de gravação. Os cinco valores de jogador são independentes.
- **Atributos e posições**. 957–959 e 843–845 compartilham A para 54 atributos e 25 posições. NewPosAtcMidCenter lê +48 e grava +49. A posição direita faz o inverso. Já 1232 IL_002C resolve T = D(P−16), em contraste com −8 do técnico comum. Os [40 controles](controles.csv) de 205 correspondem byte a byte a T+28 até T+67 em 1315 e 1316.
- **Personalidade**. 1178 resolve S = D(P+204). Os oito bytes +28 a +35 são compartilhados. Salvar por modelos carregados em momentos diferentes pode reintroduzir valores antigos. Esse efeito é uma possibilidade inferida.
- **Contrato**. 1181 resolve R = D(P+160), depois C = D(R) com guarda de nulidade. 356 e 357 compartilham 14 leituras e 12 escritas. A rota híbrida não inclui bônus de gol em +76. 747 IL_0118 deixa o empréstimo nulo.
- **Relações**. 747 IL_0124–013F usa H = D(P+208), início D(H+4) e quantidade em H+8. Para E = início + 8i, 1331 e 1332 operam em +4, +6, +7 e +0. O byte +5 fica intacto. Contagens a partir de 200 são descartadas. Em 1232 o salto IL_0095 para IL_0214 evita carregar relações pelo modelo técnico.
- **Lesões e suspensões**. 747 e 749 usam B = D(P+48), também referência do sobrenome. Verificam suspensão em B+24 e lesão em B+12, com bytes em +32 e +20 respectivamente. Se a intenção fosse usar O+48, a expressão seria P−244 na 52395. Essa hipótese não comprova o destino clínico. Soma-se a divergência de 16 bytes nos marcadores da 52395 documentada na [fase anterior](../lesoes/README.md). Nenhum ajuste foi aplicado.

## Pesquisa, edição e clonagem

1176 compacta coachsIndexs com índices da lista original e condição i < tamanho−1. O último elemento fica fora dessa passagem. Em 110 IL_030A o caso 1 segue para IL_0457. 116 distribui os sete nós abaixo. Os métodos genéricos 263 e 264 não implicam uma página staffDetails no híbrido.

|Nó|Rota de abertura e salvamento|
|---|---|
|playerAndStaffDetails|129 modo 2, 422 com 746 tipo 1, 423 e 749|
|staffAttributes|118, 205, 206 e 1233|
|playerAndStaffAttributes|123, 1133 com 957, 1134 e 959|
|playerAndStaffPositions|124, 394 e 395|
|playerStaffPrefMoves|125, 19 e 20 com 749|
|staffContract|126, 279 e 281 com seleção de 746|
|playerAndStaffRelations|122, 1154 modo 1 com 746, 1155, 1152, 557 e 1332|

Assim, salvar movimentos também alcança a escrita de identidade. Em 1124 modo 2 a predefinição usa Coach.pointer com 744 comum em vez de 746. 689 e 691 alteram CA e PA temporariamente, sem chamada direta a 716 ou 749 nesse método.

Na clonagem, 1084 modo 4 pode receber P pela pesquisa de pessoas de 489/490. 773 compara com o ponteiro de jogador de 781 acrescido de 236. Uma busca sem correspondência pode produzir −1 antes de 769, sem guarda nesse caminho. 1085 usa 744 para o destino, altera currentP, aplica 15 exclusões e conserva as relações do destino. Não há garantia de que um híbrido seja resolvido corretamente. O fluxo coletivo 1078, 787 e 744 também usa o caminho comum. 1144–1146 iteram até i < N−1. A presença desses caminhos não prova ocorrência de dano em partida.

## Como auditar

[Acessos](auditoria.csv) discrimina build, grupo, campo, sentido, base, deslocamento, largura, RID, IL e auxiliar. São 229 leituras e 199 escritas por perfil, 916 e 796 no total. A projeção inclui rotas alternativas, raízes, marcadores condicionais e uma entrada de relação. Não mede frequência em execução nem expande recursivamente as cadeias de texto. [Pares](pares.csv) reúne 216 linhas por perfil após separar acessos auxiliares. Há 193 pares simétricos, seis divergentes e 17 linhas só de leitura. Simetria não comprova validade da base. As 199 escritas projetadas por perfil descartam o retorno com pop.

Localize o RID em [métodos](metodos.csv) e a instrução em [CIL abaixo de 1000](cil0.csv) ou [CIL a partir de 1000](cil1.csv). São 317 métodos e 15.125 instruções. As 1.313 referências em [chamadas](chamadas.csv) identificam operandos MethodDef, sem resolver dinamicamente todos os despachos.

Para reproduzir a extração, use a distribuição original, a raiz do FM2008.mapping e a imagem nativa local. Execute a partir da raiz deste repositório.

```sh
python tools/hibridos.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_hibridos.py
```

O verificador confere os artefatos e simula o subconjunto CIL de 1315/1316 em 16 ciclos. Em 640 falhas individuais simuladas, a função auxiliar retornou sem alterar o byte escolhido e as demais escritas prosseguiram. Exceções lançadas e persistência após recarga permanecem sem teste dinâmico. A regeneração nativa requer o binário. As divergências ficam registradas para a modernização.
