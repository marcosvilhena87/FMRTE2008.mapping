# Fase 04.6 — Contract

**Salvar sem editar pode alterar o salário.** A tela multiplica o valor duas vezes quando a moeda é euro ou dólar. O bônus por gol segue outro caminho. A tela aceita a edição, mas o contrato não transfere esse valor entre o objeto e a memória do jogo.

## Evidência e limites

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

Conferência estática de 8.622 instruções de [121 métodos](metodos.csv), incluindo dependências e trechos compartilhados com outras telas. Cada linha de [cil.csv](cil.csv) é identificada pelo par RID e IL, com bloco, opcode, operando, símbolo, região protegida e sucessores no fim de bloco. [Chamadas](chamadas.csv) conserva o destino declarado. O despacho virtual depende do objeto. [Referências](referencias.csv) permite revisar ocorrências textuais de Contract e Loan no conjunto de corpos, inclusive literais.

A [auditoria](auditoria.csv) expande as chamadas estáticas por build e caminho. As 576 linhas representam 520 acessos ao contrato principal e 56 ao empréstimo. São 312 leituras e 264 escritas projetadas. Um híbrido tem duas rotas alternativas. Nenhuma contagem representa chamadas observadas em jogo. Os testes usam buffers sintéticos. A existência de contratos, os valores válidos e a persistência em partidas reais continuam sem homologação dinâmica.

## Resolução e ciclo de vida

D(x) representa a leitura Int32 no endereço x pelo RID 599. P é o ponteiro da entidade entregue ao carregador e C é a base do contrato.

| Caminho | Base C | Chamada de resolução | Salvamento geral |
|---|---|---|---|
| Player comum | D(D(P + 396)) | 747/IL_0152 → 367 | 749 → 357 |
| Player híbrido | D(D(P + 160)) | 747/IL_0103 → 1181 | 749 → 357 |
| Coach comum, híbrido ou humano | D(D(P + 160)) | 1232/IL_0237 → 1181 | 1233 → 357 |
| Empréstimo de jogador comum | D(D(P + 396) + 4), sujeito à identificação abaixo | 747/IL_016C → 368 | 749 → 364 |

Os RIDs 367 e 1181 retornam zero se a primeira leitura for nula. O RID 356 testa C em IL_0001 antes de preencher o objeto. Zero devolve falso sem limpar um objeto reutilizado. Os carregadores descartam a referência quando falha. O construtor 355 descarta o retorno da carga virtual. O RID 357 não valida novamente a base. O carregamento reduzido de Player pode pular a criação do contrato. No híbrido, 747/IL_0116–0118 anula Loan. Os três subtipos de Coach convergem antes de criar Contract em IL_0226.

O RID 368 soma 4 ao primeiro resultado sem a mesma guarda de nulidade. Aceita o candidato L se diferente de zero e D(L) igual a 22335388. Essa constante é fixa no editor. A aceitação de empréstimos nas quatro versões depende do valor real presente no jogo. O despacho virtual usa 363 e 364 quando o objeto é LoanContract, mesmo que a instrução cite 356 ou 357.

| Build | Inicialização de Contracts | Inicialização de Persons | P jogador | P comissão |
|---|---|---|---:|---:|
| 44497 | 366 → 365 | 1175 → 1173 | +396 | +160 |
| 48774 | 366 → 365 | 1175 → 1172 | +396 | +160 |
| 52395 | 366 → 365 | 1175 → 1171 | +396 | +160 |
| 52512 | 366 → 365 | 1175 → 1170 | +396 | +160 |

585 chama 366. As quatro alternativas de 366 chamam loadOffsets_8_0_2v2. O ramo padrão retorna sem inicializar. [Estrutura](estrutura.csv) registra as 17 atribuições de 365, incluindo a raiz do jogador. O nome da rotina não comprova que as estruturas nativas sejam idênticas.

## Campos, modalidades e cláusulas

Contract tem 16 campos de instância. O campo pointer guarda C. A tabela mostra os outros 15 e a extensão de LoanContract. R e W indicam leitura e escrita do editor. Os deslocamentos não permitem inferir o tamanho total da estrutura nativa ou atribuir significado às lacunas.

| Delta | Campo | Tipo | Principal | Empréstimo | Controle ou destino |
|---:|---|---|---|---|---|
| 4 | pPointer | Int32 | R | R | vínculo com a pessoa |
| 8 | cPointer | Int32 | R | R | nome curto via 974 |
| 16 | salario | Int32 | RW | RW | txtContrWage ou txtLoanWage |
| 24 | dataInicioDM | Int16 | RW | RW | dia inicial |
| 26 | dataInicioAno | Int16 | RW | RW | ano inicial |
| 32 | dataFimDM | Int16 | RW | RW | dia final |
| 34 | dataFimAno | Int16 | RW | RW | ano final |
| 37 | squadStatus | Byte | RW | — | cmbContrSquadStatus |
| 39 | transfLoanStatus | Byte | RW | — | dois seletores |
| 40 | unhappy | Int64 | RW | — | cksUnhappy |
| 48 | happiness | Byte | RW | — | txtContrHappiness |
| 49 | squadNumber | Byte | RW | — | txtContrSquadNum |
| 56 | agreedPrice | Int32 | — | RW | txtLoanAgreedPrice |
| 72 | apearsBonus | Int32 | RW | — | txtContrApBonus |
| 76 | goalBonus | Int32 | — | — | txtContrGoalBonus |
| 80 | cleanSheetBonus | Int32 | RW | — | txtContrCleanBonus |

O editor distingue contrato principal e empréstimo. O preço acordado é uma condição financeira do empréstimo. Os RIDs 359–360 expõem o valor e 363–364 o transferem. Não há, nesses fluxos, campo identificado para dedicação integral ou parcial, modalidade juvenil, multa rescisória, reajuste, renovação automática ou percentual de venda. O estatuto de jovem no plantel não comprova modalidade jurídica. A periodicidade do salário não é convertida por estes métodos. Essas limitações descrevem o editor, sem excluir dados adicionais no FM.

**Bônus.** 356/IL_0015 e IL_0027 leem presença e jogo sem sofrer gols. 357/IL_0012 e IL_002A os gravam. A única referência ao offset de gol é a inicialização 365/IL_0065. Os acessores 350–351 operam no objeto. Uma instância nova começa com zero nesse campo. Nem mesmo salvar os dois bônus vizinhos sobrescreve os quatro bytes de +76 a +79. O método 358 getClubPointer também é incompleto e devolve IntPtr.Zero. A tela usa cPointer diretamente e mantém os nomes de clube somente para leitura.

## Interface, eventos e conversões

110 monta a árvore e 116 encaminha a seleção a 126. O painel recebe um novo controle 267 e a chamada virtual 4 chega a 279. O tipo 0 cria Player. O tipo 2 consulta 1177 e, para o subtipo híbrido, muda para 1 e constrói Player via 746. Os demais usam Coach via 1231. O teste de currentC em 279 permite saltar à seção de empréstimo. O RID 270 traduz os grupos e popula as listas com 283. Ver [25 associações de eventos](eventos.csv) e [textos nos dois idiomas](idiomas.csv). Os RIDs 277–278 mudam cores de foco. 273, 285 e 286 retornam sem validar os dados.

### Moeda

1101 fixa os fatores. 1093 e 1094 multiplicam em Double, chamam Math.Round e convertem para Int32. 1095 e 1096 dividem, mas não são chamados por 279 ou 281. O salário em euros passa por 279/IL_02F1 e 281/IL_0090. A tabela simula entrada 10.000, sem alteração textual, desde que o salvamento alcance a escrita.

| Configuração | Fator | Exibição | Valor enviado |
|---|---:|---:|---:|
| 0, euro | 1,45 | 14.500 | 21.025 |
| 2, dólar | 1,93 | 19.300 | 37.249 |
| Outro ramo, libra | 1 | 10.000 | 10.000 |

O padrão se repete nos três bônus, no salário do empréstimo e no preço acordado. O bônus por gol só muda no objeto. A conversão ocorre depois de Int32.Parse. Arredondar duas vezes pode divergir de aplicar o fator ao quadrado uma única vez.

### Datas e situações

1097 soma DM dias a 1º de janeiro do ano armazenado. 279 usa mês e dia resultantes com o ano original. 281 salva DayOfYear menos um e Year em Int16. Em 2008, DM 59 corresponde a 29 de fevereiro. Em 2007 corresponde a 1º de março. Um DM fora do ano pode produzir dia e mês de outro ano e perder esse deslocamento na montagem da data. Não há validação de início anterior ao término em 281.

* Plantel usa índice igual ao byte menos um. Na volta soma um. Os valores 1 a 7 correspondem a indispensável, primeira equipe, rotação, reserva, jovem promessa, jovem e dispensável. Zero representa índice −1. Valores acima de 7 podem exceder a lista.
* Transferência usa 1 listado, 4 nenhum, 8 a pedido e 16 indisponível. Empréstimo usa 0 nenhum, 2 listado e 64 indisponível. 282 começa com 0 e 4, trata valores definidos e, para os demais, compara diferenças com os valores enumerados. 284 soma as duas seleções quando ambas existem e currentC está presente. Os eventos estão ligados em 266/IL_072B e IL_0840. 281 não recalcula o byte. A [simulação dos 256 valores](status.csv) encontra 12 somas reversíveis. Os valores isolados 0, 2 e 64 exibem o par padrão. A mudança efetiva depende do disparo dos eventos. Isso não prova que os outros 244 valores ocorram no jogo.
* Insatisfação usa os 64 itens 2000–2063 de 269. 279 limpa as marcas e 272 aplica os bits ativos. 275 limpa todos e 276 marca todos. 271 e 274 empacotam do bit menos significativo ao mais significativo, em oito bytes. Todos marcados produzem Int64 −1. O último byte parcial de 274 só seria problemático fora da lista de 64. A ação coletiva 1146 define happiness em 100 e unhappy em zero, depois chama 749 em IL_013F e pode regravar outros campos.

### Falhas de salvamento

**Comissão técnica.** 279/IL_00CF desvia para IL_02D4 e pula o preenchimento dos bônus e dados de plantel. 280 oculta esses controles. 281 testa currentC e ainda executa Int32.Parse no bônus por presença em IL_002B, IL_00C0 ou IL_0142. Com texto vazio, FormatException interrompe o fluxo antes de IL_0283. Não há inicialização numérica desses textos em 266. Mesmo com textos válidos, campos ocultos podem substituir os valores lidos. A gravação geral via 1233 não passa por esses parses. O efeito na sessão WinForms precisa de teste dinâmico.

**Gravação parcial.** 131/IL_003A chama save virtual e atualiza a mensagem após retorno. 281 grava primeiro o principal e depois o empréstimo. 749 segue a ordem inversa. 356 faz 14 leituras e 357 emite 12 escritas, mesmo sem edição individual. 363 e 364 fazem 8 e 6. Os auxiliares de leitura 597, 598, 599 e 601 usam 1411. Os de gravação 605, 604, 603 e 602 usam 1413 para 1, 2, 4 e 8 bytes respectivamente. 1413 descarta o resultado nativo e repassa a contagem, descartada com pop em 357 e 364. Não há transação, releitura ou restauração nesse caminho. A mensagem de sucesso não confirma persistência.

## Reprodução

Na raiz do repositório, com Python e as duas árvores de referência indicadas acima, execute os comandos abaixo. O segundo também funciona sozinho com os CSV e listagens publicados. Sem as fontes originais, ele testa a reprodução local e reutiliza os textos exportados.

```sh
python tools/contrato.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping
python tools/verificar_contrato.py
```

O [extrator](../../tools/contrato.py) compara a imagem e as constantes do enum. O [verificador](../../tools/verificar_contrato.py) compara os CSV regenerados, confronta os offsets com um mapa independente, verifica intervalos em buffers, 64 máscaras, as combinações de status, exemplos monetários e 1.096 dias de 2007, 2008 e 2100. Não executa o editor nem escreve na memória do jogo. As inconsistências ficam registradas para a modernização.
