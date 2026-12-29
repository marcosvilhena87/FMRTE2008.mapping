# Fase 04.1 — PlayerInfo

**Resultado.** Os 20 campos de jogador e seus 20 correspondentes híbridos têm a mesma largura e o mesmo deslocamento na leitura e na gravação dentro de cada perfil. Não há variação desses 40 deslocamentos entre as quatro builds. A distinção importante está na origem do ponteiro e nos controles que transformam o valor. A idade pode ser antecipada, a moeda é arredondada e a tela de movimentos só representa 48 dos 64 bits.

## Evidência

Fonte primária [FMRTE2008 original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 de FMRTE.exe `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados apenas o leitor CIL e suas dependências. Os nomes dos movimentos vêm dos XML distribuídos com a imagem, conferidos pelos identificadores dos blobs. Nenhuma correção foi aplicada ao original.

| Arquivo | Como consultar |
|---|---|
| [Métodos](metodos.csv) e [instruções](cil.csv) | 138 métodos e 10.112 instruções. Usar RID decimal e IL hexadecimal. O token identifica a linha da [matriz global](../../cil/matriz.csv) |
| [Campos](campos.csv) | Uma linha por propriedade e layout, com tokens, acessores, controle, evento de validação, offset, quatro valores e chamadas de memória |
| [Auditoria por build](auditoria.csv) | 160 linhas, cada uma com intervalo inclusivo de bytes, leitura em 715 e gravação em 716 |
| [Consumidores](consumidores.csv) e [eventos](eventos.csv) | 62 referências diretas externas a membros e 84 registros nos dois formulários, incluindo controles de contexto. Os vínculos por nome estão em campos.csv |
| [Movimentos](movimentos.csv) e [presets](presets.csv) | Bit, byte, máscara, IL, chave, rótulos originais em português e inglês e nove combinações |

O recorte inclui 43 métodos próprios de PlayerInfo com 724 instruções. O restante corresponde aos consumidores, conversores, interface, carregamento e serviços de memória. Há sobreposição com a [Fase 04](../README.md). Os totais não devem ser somados. O arquivo cil.csv registra o símbolo resolvido quando disponível, bloco, regiões protegidas e sucessores no final do bloco. Para as capturas e os finally, consultar [excecoes.csv](../../cil/excecoes.csv).

## 1. Construção e escolha de layout

PlayerInfo é o TypeDef 0x0200002E. Possui 22 campos, sendo pointer público Int32, type privado Int8 e 20 valores privados com acesso por 40 métodos públicos, RIDs 674–713. Os getters usam ldfld e os setters usam stfld. Não há normalização, multiplicador de atributos ou gravação no jogo nos acessores.

1. Player.loadPlayer, RID 747/IL_006A, chama 714 com P e type. O campo Information recebe o objeto em IL_006F, antes do desvio infoOnly.
2. O construtor 714 registra type e chama 715. A leitura guarda P em pointer. O teste 715/IL_000E envia qualquer tipo diferente de 1 a IL_017C. O híbrido segue por IL_0013.
3. O RID 749 testa Information em IL_007B e chama 716 em IL_0083. O teste 716/IL_0007 envia tipo diferente de 1 a IL_01ED. O híbrido segue por IL_000C. Todos os 20 valores do ramo são enviados, ainda que um único controle tenha sido alterado.
4. P é o ponteiro da entrada de Players no caminho comum e de Persons no híbrido. Os modos de tela não são o discriminador interno. 422/IL_002E usa 744 para o jogador e IL_0047 usa 746 com tipo 1 para o híbrido. A [Fase 03](../../pesquisa/README.md) documenta a seleção da entidade.

## 2. Mapa integral dos campos

Os números são deslocamentos decimais em bytes relativos ao P recebido. As larguras são as dos tipos da imagem. O mapa vale para 8.0/44497, 8.0.1/48774, 8.0.2/52395 e 8.0.2/52512.

| Propriedade | Significado no editor | Tipo | Jogador | Híbrido | Get / set | Controle |
|---|---|---|---:|---:|---|---|
| Fitness | Condição física | Int16 | +8 | −284 | 676 / 677 | txtFitness |
| MatchEx | Ritmo de jogo | Int16 | +10 | −282 | 678 / 679 | txtMatchExerc |
| Jadeness | Cansaço | Int16 | +12 | −280 | 680 / 681 | txtJadeness |
| HomeRep | Reputação no país de origem | Int16 | +14 | −278 | 682 / 683 | txtHomeRep |
| CurRep | Reputação atual | Int16 | +16 | −276 | 684 / 685 | txtCurRep |
| WorldRep | Reputação mundial | Int16 | +18 | −274 | 686 / 687 | txtWorldRep |
| Ca | Capacidade atual | Int16 | +20 | −272 | 688 / 689 | txtCA |
| Pa | Capacidade potencial | Int16 | +22 | −270 | 690 / 691 | txtPA |
| Peso | Peso | Int16 | +28 | −264 | 692 / 693 | txtPeso |
| Altura | Altura | Int16 | +30 | −262 | 694 / 695 | txtAltura |
| Value | Valor do jogador | Int32 | +36 | −256 | 698 / 699 | txtValue |
| AskValue | Preço pedido | Int32 | +40 | −252 | 700 / 701 | txtAskValue |
| Morale | Moral | UInt8 | +72 | −220 | 696 / 697 | txtMorale |
| PrefMoves | Movimentos preferidos | Int64 | +208 | −84 | 674 / 675 | chkPlayersPrefMoves |
| DiaMesNasc | Dias desde 1º de janeiro | Int16 | +308 | +72 | 702 / 703 | txtPlayerDOB |
| AnoNasc | Ano de nascimento | Int16 | +310 | +74 | 704 / 705 | txtPlayerDOB |
| IntCaps | Jogos internacionais | UInt8 | +327 | +91 | 706 / 707 | txtIntCaps |
| SubCaps | Jogos da categoria de base | UInt8 | +328 | +92 | 710 / 711 | txtSubCaps |
| IntGoals | Gols internacionais | UInt8 | +329 | +93 | 708 / 709 | txtIntGoals |
| SubGoals | Gols da categoria de base | UInt8 | +330 | +94 | 712 / 713 | txtSubGoals |

Os primeiros 14 campos desta tabela têm diferença de −292. Os últimos seis têm diferença de −236. São 45 bytes úteis por layout, distribuídos por intervalos descontínuos e sem sobreposição interna. Não se deve interpretar esse total como tamanho da estrutura externa. A ordem física das estatísticas intercala as duas categorias. Os métodos não calculam gols a partir de partidas nem impõem uma relação entre os totais.

### Auditoria individual

| Tipo | Campos por ramo | Leitura | Gravação | Bytes por campo |
|---|---:|---|---|---:|
| UInt8 | 5 | 597 | 605 | 1 |
| Int16 | 12 | 598 | 604 | 2 |
| Int32 | 2 | 599 | 603 | 4 |
| Int64 | 1 | 601 | 602 | 8 |

Por exemplo, Ca comum usa 715/IL_01DE e 716/IL_0277. No híbrido usa 715/IL_001B e 716/IL_001E. As outras 38 correspondências estão no [mapa de campos](campos.csv). A [auditoria](auditoria.csv) expande os mesmos locais pelos quatro perfis. São 80 chamadas estáticas na classe, equivalentes a 160 leituras e 160 gravações a verificar na matriz das builds.

As leituras passam por 1411. O RID 597 extrai o primeiro byte sem sinal e os demais decodificam com BitConverter. Para gravação, 602–604 usam 1413. 605 usa GetBytes(Int16) e 1412 solicita o comprimento menos um, portanto um byte. A [análise das primitivas](../../memoria/README.md) detalha o retorno nativo. Em 716, cada uma das 40 chamadas é seguida de pop. Não há verificação local da contagem, releitura ou reversão. A execução do caminho de interface que exibe saved não prova persistência.

## 3. Interface e regras de validação

422 cria 15 vínculos de Text com currentP.Information. Os outros cinco valores passam por controles manuais de data, dinheiro e movimentos. A sobrecarga Add usa false e modo numérico 1 de DataSourceUpdateMode. O RID 397 registra Enter, Leave e, nos casos abaixo, Validated. O tratamento de texto em Validated é distinto dos setters da entidade.

| Grupo | Enter | Validated | Resultado do evento |
|---|---:|---:|---|
| Ca e Pa | 405 | 408 | Limita individualmente a 1–200 |
| HomeRep, CurRep, WorldRep, Fitness, MatchEx | 400 | 410 | Limita a 1–10000 |
| Jadeness | 402 | 409 | Limita a −1000–1000 |
| Morale | 401 | 407 | Limita a 1–20 |
| Peso, Altura, IntCaps, IntGoals, SubCaps, SubGoals | 404 | Ausente nesse registro | Enter e Leave alteram apresentação, sem limite específico identificado |
| Value e AskValue | 403 | Tratamento em 423 | Mostra a moeda selecionada e usa Int32.TryParse ao salvar |

Os quatro eventos de validação substituem por 1 o texto que falhar em Int32.TryParse. O nome txtMAX1000_enterEvent do RID 400 contrasta com a faixa 1/10000 realmente exibida. Os RIDs 411–415 classificam faixas por cores, mas 411 só aparece como chamador de si próprio. Não se confirmou ligação externa dessa rotina. Não foi identificado teste Ca ≤ Pa, conversão percentual automática de Fitness ou MatchEx nem multiplicação por AttributesRangeMultiplier em PlayerInfo.

**Divergência de moral.** O botão de inspiração 1146 define Fitness e MatchEx em 10000 e Morale em 100. O evento 407 da tela de informações pessoais limita o texto a 20. O byte comporta 100 e o setter 697 não aplica esse limite. São dois caminhos com regras diferentes. A sequência de validação real do Windows Forms precisa ser observada antes de concluir o que ocorre ao reabrir e salvar.

**Outros consumidores.** 1141 monta a grade com CA, PA, idade e as quatro estatísticas. 1085 opera sobre nascimento, valores, estatísticas, altura e peso conforme os [grupos de clonagem](../clonagem.csv). Os botões 1123 e 1125–1130 enviam a 1124 os pares 200/200, 160/190, 140/170, 120/150, 100/130, 50/100 e 1/50. Ali os setters atingem um objeto local sem chamada subsequente a 716 ou 749. Não há confirmação de persistência por essa sequência.

## 4. Nascimento, calendário e idade

1097 cria 1º de janeiro do ano informado, soma DiaMesNasc com AddDays e devolve mês e dia. O zero representa 1º de janeiro. O RID 422 chama 1097 em IL_05B2 e cria novamente a data com AnoNasc antes de atribuir o seletor em IL_05D4. O mínimo explícito do seletor é 01/01/1900, definido por 397/IL_152E. 423 lê Year em IL_0041 e DayOfYear em IL_0065, subtrai 1 deste último e converte ambos para Int16.

| Data | AnoNasc | DiaMesNasc |
|---|---:|---:|
| 01/01/2008 | 2008 | 0 |
| 29/02/2008 | 2008 | 59 |
| 01/03/2008 | 2008 | 60 |
| 31/12/2008 | 2008 | 365 |
| 31/12/1999 | 1999 | 364 |

Uma soma que cruza o ano não devolve o ano ajustado ao chamador. O par original pode ser reinterpretado ao reconstruir a data. O catch de 422 cobre IL_0051 até antes de IL_079B e descarta a exceção, podendo deixar parte da tela sem preencher.

**Idade é calculada.** 1099 lê o dia acumulado em Int16 e o ano dois bytes adiante. As referências hexadecimais são 023D6564, 018FD16C, 0191530C e 0191530C na ordem das quatro builds. O caminho padrão devolve DateTime.Today. Em 110/IL_0754–0768 e 1141/IL_0146–015A, o editor subtrai ticks de nascimento dos ticks atuais, constrói DateTime com a duração e usa Year menos 1. O ramo de comissão de 110 repete o padrão em IL_0245–0259.

Exemplo sintético reproduzido pelo modelo de calendário, com nascimento em 10/05/1987 e partida em 09/05/2008. A idade por aniversário é 20. O cálculo da duração a partir do ano 1 resulta em 21. A diferença surge da posição dos anos bissextos nos dois intervalos. Não há um campo independente de idade a gravar.

## 5. Valores e moedas

A unidade de origem é a libra. O enum GameCurrencies foi conferido contra a tabela Constant da imagem. 641 inicializa a moeda em zero e o config.xml distribuído especifica Pound. O RID 1101 inicializa os dois fatores fixos.

| Moeda | Exibir, RID 422 | Salvar, RID 423 |
|---|---|---|
| Euro, 0 | 1093 multiplica por 1,45 | 1095 divide por 1,45 |
| Pound, 1 | Valor direto | Valor direto |
| Dollar, 2 | 1094 multiplica por 1,93 | 1096 divide por 1,93 |

Os conversores usam Double, Math.Round(Double) e conv.i4. No empate, o arredondamento é para o inteiro par. Assim, 10 libras exibem 14 euros. A conversão de um texto digitado pode mudar sua representação ao recarregar. Dois euros viram uma libra e voltam como um euro. Um dólar vira uma libra e volta como dois dólares. O teste não extrapola para valores fora da faixa de Int32.

Os testes Int32.TryParse em 423/IL_0081 e IL_00EF são independentes. Se um falha, seu setter é pulado. O caminho ainda pode chamar 749 com o valor anterior desse campo. Não foi encontrada uma trava contra valores negativos válidos para Int32 nesse trecho.

## 6. Movimentos preferidos

PrefMoves usa Int64 em +208 ou −84. O RID 17 insere 48 opções em ordem, chaves 4000–4047. O [catálogo bilíngue](movimentos.csv) preserva a grafia original. A posição na lista determina o bit. O bit 0 é o menos significativo do primeiro byte. A chave 4047 corresponde ao bit 47, máscara 0x800000000000. Os 16 bits superiores não têm opção correspondente.

- 19 chama 18, desmarca tudo com 14 e aplica 16. Este percorre o BitArray de 64 bits e marca apenas os bits ativos. Não verifica se o índice está abaixo da contagem da lista antes de SetItemCheckState em IL_0023.
- 11 e 12 acionam 13 e 14 sobre os 48 itens. Os nove [presets](presets.csv) chamam 16 diretamente, sem desmarcar a seleção anterior. Por exemplo, 22 marca o bit 41 e 23 adiciona os bits 1, 5 e 47.
- 15 cria um vetor de 48 + 16 booleanos, copia os marcados, completa com zeros, chama 21 em IL_006D e ToInt64 em IL_0073. 21 agrupa oito bits por byte. 20 atribui o resultado via 675 e chama 749. Selecionar tudo produz 0x0000FFFFFFFFFFFF.
- Um bit alto ativo leva a um índice inexistente na simulação de 16. Se o caminho de salvamento da tela for alcançado, 15 não preserva esses bits. Essa limitação é específica da reconstrução da máscara pela interface. A leitura e gravação diretas de 715/716 preservam a largura de 64 bits.

Há diferenças semânticas entre rótulos. Por exemplo, a chave 4004 trata de troca de flancos no português e deslocamento para os canais no inglês. As chaves 4037 e 4038 também merecem revisão de tradução. Isso não altera o bit selecionado. Não se inferiu qual descrição corresponde à lógica do jogo.

## 7. Reprodução e limites

Executar na raiz com Python 3, sem otimização.

```sh
python tools/verificar_playerinfo.py
python tools/playerinfo.py --original /pasta/do/FMRTE2008 /pasta/do/FM2008.mapping
```

O [extrator](../../tools/playerinfo.py) aceita a pasta com FMRTE.exe e Languages. Com --original verifica a imagem, o enum, os XML e cada IL, opcode e operando. Sem os originais reutiliza os rótulos já versionados em movimentos.csv. Essa segunda modalidade não autentica novamente as traduções.

O [verificador](../../tools/verificar_playerinfo.py) compara os CSVs gerados em diretório temporário e reaproveita o interpretador parcial de Player. Foram testados 320 casos de campo, combinando dois extremos do tipo, 20 propriedades, dois layouts e quatro perfis. Em cada caso, o teste lê o extremo, chama o getter, altera somente a propriedade escolhida e verifica o destino, a largura e os demais valores enviados por 716. A memória é um dicionário sintético com intervalos verificados separadamente. Esses ensaios validam os endereços e chamadas, sem simular uma transferência nativa byte a byte.

Também foram exercitados os 64 bits isolados, os nove presets em sequência, a seleção completa, 28 entradas de validação, 18 conversões de ida e volta e exemplos de arredondamento. O modelo de calendário percorre 1.462 datas de 1900, 1999, 2000 e 2008, além do caso de idade. O interpretador substitui serviços de framework e controles por modelos locais. As conclusões sobre o Windows Forms, a persistência no jogo e a presença de bits altos em partidas reais continuam pendentes de homologação nas quatro builds.
