# Fase 04.7 — LoanContract

**Na build 52395, 22335388 é o endereço da tabela virtual da classe nativa LOAN_CONTRACT na base preferencial da imagem.** O editor lê o primeiro inteiro do objeto de empréstimo e exige igualdade exata com esse endereço. Se o valor divergir, a tela pode ocultar um empréstimo existente. A ausência do painel não comprova ausência de vínculo.

## Fontes e alcance

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A evidência nativa adicional vem do fm.exe fornecido pelo usuário, versão de arquivo 8.0.2.52395, SHA-256 `157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d`. Nenhum binário foi incluído no repositório. Análise estática e simulação local, sem sessão do jogo.

* [84 métodos](metodos.csv) e [6.840 instruções](cil.csv) conferidos com o FMRTE original. A chave de cada instrução é RID e IL. A listagem preserva operando, símbolo, bloco, região protegida e sucessores finais.
* [Vínculos](vinculos.csv) identifica referências no conjunto dos corpos CIL, inclusive os acessos dos controles. O despacho virtual deve ser interpretado pelo tipo da instância.
* [Auditoria](auditoria.csv) registra por build os três acessos do resolvedor no caminho aceito, as oito leituras e as seis gravações. As últimas 56 linhas lógicas detalham operações já contabilizadas na [Fase 04.6](../contrato/README.md). As consultas auxiliares para exibir nomes não entram nos 68 acessos.
* [Evidência RTTI](rtti.csv) distingue endereço virtual de posição em arquivo. Só existe evidência nativa direta para uma das quatro builds.

## Identificação nativa

O literal decimal ocorre uma vez nos corpos CIL examinados, em 368/IL_0023. O RID 585 consulta FileVersion e FilePrivatePart antes de chamar 960. Para a imagem fornecida, a parte privada no recurso de versão é 52395. O texto de produto 8.0.2f117931 usa outra numeração.

| Evidência na imagem PE32 | Valor |
|---|---|
| Base preferencial | 0x00400000 |
| Tabela virtual em .rdata | 0x0154CF9C |
| Posição no arquivo desta imagem | 0x0114CF9C |
| Ponteiro anterior à tabela, em 0x0154CF98 | 0x01720E70, localizador RTTI |
| Descritor do tipo | 0x018B1FBC, .?AVLOAN_CONTRACT@@ |
| Descritor da hierarquia | 0x01720E60 |
| Tipos enumerados | LOAN_CONTRACT, CONTRACT, PROPERTIED |

As oito primeiras entradas examinadas apontam para .text. A identificação vem do descritor de tipo e da hierarquia, sem depender de proximidade numérica. O RID 368 não consulta RTTI, não ajusta a constante pela base de carregamento e não seleciona um valor por versão. Uma mudança de endereço pode gerar falso negativo. Uma igualdade isolada tampouco valida pessoa, clube ou datas.

| Build | Inicialização de clubes via Teams | Inicialização contratual | Comparação do editor | Confirmação nativa |
|---|---|---|---|---|
| 44497 | 996 → 993 → 967 | 366 → 365 | 22335388 | Pendente |
| 48774 | 996 → 994 → 967 | 366 → 365 | 22335388 | Pendente |
| 52395 | 996 → 992 → 967 | 366 → 365 | 22335388 | RTTI confirmado |
| 52512 | 996 → 991 → 967 | 366 → 365 | 22335388 | Pendente |

O seletor isolado de clubes 969 retorna −1 para 52395. O carregamento de 585 → 590/IL_0068 usa 996 e alcança 967 inclusive para essa build. Não se deve inferir ausência do nome curto a partir de 969.

## Herança, construção e resolução

O tipo gerenciado 0x02000015 deriva de Contract, 0x02000014. Declara um único campo privado Int32, agreedPrice (0x0400017E), e uma propriedade pública AgreedPrice (0x1700002B). Os RIDs 359 e 360 apenas leem e atribuem esse campo. PROPERTIED pertence à hierarquia nativa. Não se presume identidade entre os layouts gerenciado e nativo.

| RID | Função e comportamento |
|---|---|
| 361 | Construtor com ponteiro chama 354, atribui pointer, despacha 356 para 363 e descarta o booleano. |
| 362 | Construtor vazio chama 354. É o escolhido por 747/IL_00E9. |
| 363 | Sobrescreve 356. Atribui pointer antes da guarda de zero em IL_000D. Zero devolve falso em IL_00AC. Não chama a carga da base. |
| 364 | Sobrescreve 357. Regrava seis valores sem chamar a gravação da base ou repetir a identificação. |

P é o ponteiro do jogador, R é a raiz e D é uma leitura Int32 pelo RID 599. A entrada D(R) pertence ao contrato principal. O empréstimo usa a entrada seguinte.

| RID 368 | Operação |
|---|---|
| IL_0001–000F | R = D(P + 396) |
| IL_0011–0019 | L = D(R + 4), mesmo quando R é zero |
| IL_001B | Se L for zero, retorna zero em IL_002E–002F |
| IL_001E–0028 | Compara D(L) com 0x0154CF9C |
| IL_002A–002D | Retorna L se igual, zero se diferente |

Com R nulo há tentativa de leitura no endereço 4. O RID 1411 descarta o resultado nativo e 599 converte o buffer sem conferir a contagem. Falha e ausência legítima podem se confundir. O RID 363 aceita qualquer ponteiro não nulo quando chamado diretamente. A identificação pertence ao resolvedor.

**Player.** O construtor 744 solicita carga completa. O RID 745 passa verdadeiro a 747 independentemente do argumento infoOnly e salta para IL_01AD em 747/IL_0087. O construtor 746 encaminha o tipo. Na carga completa do jogador comum, 747/IL_016C chama 368 mesmo se o principal não carregou. IL_0171 chama virtualmente 356, executando 363. Se falhar, IL_017A anula Loan. Em 747/IL_0118, o híbrido recebe Loan nulo mesmo após sucesso do contrato principal. A tela 279 usa 746 para o híbrido e zera currentL em IL_00B0 no ramo Coach. Os RIDs 421 e 743 removem referências gerenciadas sem cancelar o empréstimo no jogo.

## Estrutura e transferências de dados

Todos os deslocamentos são relativos a L. A tabela registra as chamadas de memória, em ordem de leitura. RIDs 599 e 603 tratam Int32, 598 e 604 tratam Int16. O maior byte acessado é +59. O tamanho completo da estrutura nativa permanece indeterminado.

| Campo | Delta | Tipo | Leitura 363 | Escrita 364 |
|---|---:|---|---|---|
| cPointer | 8 | Int32 | IL_0022 | — |
| pPointer | 4 | Int32 | IL_0034 | — |
| salario | 16 | Int32 | IL_0046 | IL_0012 |
| agreedPrice | 56 | Int32 | IL_0058 | IL_008A |
| dataFimAno | 34 | Int16 | IL_006A | IL_002A |
| dataFimDM | 32 | Int16 | IL_007C | IL_0042 |
| dataInicioAno | 26 | Int16 | IL_008E | IL_005A |
| dataInicioDM | 24 | Int16 | IL_00A0 | IL_0072 |

A carga lê 24 bytes de dados e a gravação cobre 16. O identificador, os dois ponteiros e os intervalos externos a essas seis escritas ficam intactos no modelo. As propriedades herdadas de bônus, número, satisfação e estatuto não participam de 363 ou 364.

## Clubes, navegação e controles

A árvore 110/IL_05A2–05D7 usa Loan.cPointer quando Loan existe. Só recorre a Contract.cPointer quando Loan está ausente. Se o primeiro clube for inválido não há segunda tentativa com o principal nesse ramo. O sentinela testado é −1. A tela apresenta separadamente o clube principal (279/IL_036C) e o clube do empréstimo (279/IL_0508). Em termos funcionais, são os candidatos a cedente e receptor. Determinar os clubes de uma pessoa concreta exige uma instância do jogo.

O RID 974 soma 56 ao ponteiro do clube B. O RID 980 entrega D(D(B + 56) + 8) ao leitor de texto 594. O campo txtLoanClubID é somente leitura (266/IL_1AB0) e exibe o nome curto, apesar do sufixo ID. O +56 do clube não é o +56 do empréstimo.

116 → 126 instala o controle. 279/IL_00BB permite prosseguir sem contrato principal. O teste de currentL em IL_03FE leva a mostrar grpEmprestimo em IL_0595 ou ocultá-lo em IL_05A2. Os [textos originais](../contrato/idiomas.csv) usam 2065 e l214–l218. Os [eventos](../contrato/eventos.csv) de foco apenas alteram cores.

| Controle | Leitura da tela em 279 | Salvamento em 281 |
|---|---|---|
| txtLoanAgreedPrice | IL_0410, 046C, 04B8 | IL_02A6, 02F8, 033A |
| txtLoanWage | IL_0435, 0491, 04D8 | IL_02C6, 0318, 0355 |
| txtLoanDataInic | IL_0532 | IL_0370 e 03B4 |
| txtLoanDataFim | IL_0570 | IL_0392 e 03D4 |
| txtLoanClubID | IL_04F8 | Sem escrita |

**Valores.** 279 e 281 chamam 1093 para euros e 1094 para dólares. Ambos multiplicam e arredondam. Os inversos 1095 e 1096 não entram nesse trecho. Sem edição textual, 10.000 vira 14.500 e depois 21.025 em euros, ou 19.300 e depois 37.249 em dólares. No ramo de libras permanece 10.000. O efeito vale para preço e salário quando o fluxo alcança 364. A gravação direta de 749 usa os valores do objeto sem essa segunda conversão. O preço é um inteiro, sem indicador independente de compra obrigatória ou opcional. Não há cálculo de percentual salarial.

**Datas.** 1097 soma DM dias a 1º de janeiro. A tela reconstrói a data com o ano armazenado. 281 separa Year e DayOfYear menos um. Dia 59 é 29 de fevereiro em 2008. Não há validação local de ordem cronológica. Valores inválidos ou texto não numérico podem interromper o salvamento.

**Modalidades.** Os valores 0, 2 e 64 de disponibilidade para empréstimo pertencem ao byte +39 do principal (282–284). Eles não criam, prorrogam nem encerram um vínculo. Os fluxos analisados não oferecem seleção do clube, divisão percentual do salário, taxa periódica separada, chamada de volta, restrição contra o cedente ou modalidade de compra. A existência dessas condições no jogo não se resolve pela interface do editor.

## Ordem, falhas e reprodução

131 → 281 salva primeiro o principal em IL_0283 e depois o empréstimo em IL_03F3. 749 faz o inverso em IL_00BC e IL_00CF. A ação coletiva 1146 também chama 749. Cada chamada de 364 descarta a contagem devolvida. A simulação de uma escrita sem efeito em cada uma das seis posições confirmou que as demais prosseguem quando a chamada retorna normalmente. Não há rollback nem releitura. Uma exceção que interrompa o método é um cenário diferente.

Na raiz, execute o [extrator](../../tools/emprestimo.py) com os dois repositórios de referência e a imagem indicada. O [verificador](../../tools/verificar_emprestimo.py) funciona separadamente sem binários.

```sh
python tools/emprestimo.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping --fm /caminho/fm.exe
python tools/verificar_emprestimo.py
```

O primeiro comando valida a imagem e a cadeia RTTI da amostra específica. O segundo regenera as tabelas do editor, interpreta o subconjunto CIL de 368, 363 e 364 em buffers sintéticos e confronta os acessos com a matriz. São 20 resoluções, 4 cargas nulas, 4 ciclos completos e 24 falhas de escrita simuladas. Os perfis repetem o mesmo código do editor. Não houve execução de WinForms nem gravação em partida. As inconsistências foram preservadas para a modernização.
