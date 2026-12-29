# Fase 04.9 — Lesões e suspensões

**Na amostra 52395, os dois valores comparados pelo FMRTE estão 16 bytes acima dos endereços das tabelas virtuais gravadas pelo inicializador nativo.** Ao reproduzir esses valores nativos nos testes, o editor ignora as contagens, mesmo positivas. As duas caixas ficam ocultas no fluxo normal de carga de um objeto novo e a gravação desses bytes é pulada. Isso explica um possível falso negativo. A conclusão é condicionada aos valores que estiverem na memória da sessão.

## Evidência e limites

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A comparação nativa usa o fm.exe fornecido pelo usuário, arquivo 8.0.2.52395, SHA-256 `157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d`, base preferencial 0x00400000. A análise estática não demonstra persistência em partida, efeitos médicos ou disciplinares, nem os valores carregados em outras versões. Nenhum executável acompanha a publicação.

* [Métodos](metodos.csv) e [CIL](cil.csv) documentam 72 métodos e 10.538 instruções conferidas na imagem original. O par RID e IL identifica a instrução, com bloco, operando, símbolo, região protegida e sucessores finais.
* [Referências](referencias.csv), [eventos](eventos.csv) e [idiomas](idiomas.csv) ligam campos, controles e consumidores. A grafia Baned é a do programa.
* [Perfis](perfis.csv) e [auditoria](auditoria.csv) expandem o caminho comum pelos quatro seletores e duas origens de P. São 64 leituras e 16 escritas potenciais em oito combinações. Cada cenário de carga e salvamento inclui duas leituras da raiz, quatro comparações com leitura Int32, duas leituras condicionais de byte e duas escritas condicionais. Os cliques coletivos reutilizam essas chamadas.
* [Comparação nativa](nativo.csv) contém somente a build com evidência direta.

## 1. Campos e regras

| Estado | Campo Byte privado | Token de propriedade bool | Getter | Setter |
|---|---|---|---:|---:|
| Lesão | _isInjured 0x040002E0 | 0x1700005F | 717 | 718 |
| Suspensão | _isBaned 0x040002DF | 0x17000060 | 719 | 720 |

Os getters usam o teste de zero. Os setters só atribuem zero quando o valor anterior era diferente de zero e o argumento é falso. Um byte 3 continua 3 ao receber verdadeiro. Depois de receber falso, permanece 0 mesmo se a caixa for marcada novamente. O editor não cria lesões ou suspensões por essa via.

InjuryProne é outro campo, de suscetibilidade. Os RIDs 856–857 e 958/045D, 959/0492 operam no bloco de atributos +102. A ação de curar não programa uma redução dessa característica. A recuperação de condição física, ritmo e moral também é distinta.

## 2. Origem e resolução

P é o ponteiro fornecido ao construtor de Player. D é a leitura de 32 bits do RID 599. Em ambos os estados B = D(P + 48). O RID 422 usa 780 → 744 para o jogador comum e 1183 → 746 com tipo 1 para o jogador-técnico. O segundo P vem da lista de pessoas. O bloco é executado antes da guarda de carga reduzida de 747/0087, inclusive pelo construtor 745. Nenhum ajuste especial para o híbrido ocorre neste bloco. A equivalência do código não comprova que o objeto nativo híbrido possua o mesmo layout.

| Operação | Carga RID 747 | Salvamento RID 749 | Endereço |
|---|---|---|---|
| Raiz | IL_000E | IL_000C | P + 48 |
| Comparar suspensão | IL_001D | IL_001B | B + 24 |
| Byte de suspensão | IL_0031 | IL_0034 | B + 32 |
| Comparar lesão | IL_0044 | IL_0043 | B + 12 |
| Byte de lesão | IL_0058 | IL_005C | B + 20 |

A ordem é suspensão e depois lesão. Os testes são independentes. Cada endereço de comparação fica oito bytes antes do byte de estado. Os desvios de desigualdade em 747/0027 e 004E evitam a atribuição. Num objeto novo, um marcador divergente e uma contagem zero parecem iguais na interface. Reutilizar um objeto pode conservar o valor anterior. Não há validação explícita de B contra zero antes dessas leituras.

| Build | 758 → inicializador | Lesão exigida | Suspensão exigida | Marcador de jogador para o elenco |
|---|---:|---:|---:|---:|
| 44497 | 756 | 22720400 | 22720460 | 22427308 |
| 48774 | 755 | 22880960 | 22881020 | 22585628 |
| 52395 | 754 | 22976600 | 22976660 | 22721556 |
| 52512 | 754 | 22976600 | 22976660 | 22721556 |

Os RIDs 754–756 inicializam a raiz em IL_036B, os marcadores em IL_0375 e IL_037F, e os deslocamentos em IL_0386 e IL_038D. A versão 52395 usa a mesma rotina de 52512. A compatibilidade nativa das builds 44497, 48774 e 52512 permanece aberta.

## 3. Evidência nativa de 52395

A rotina em 0x00CB4B2A chama 0x00D21300 e armazena o resultado em +48 em 0x00CB4B3B. O inicializador zera ponteiros e contagens e instala duas tabelas. O descritor RTTI acessível antes de cada tabela identifica os contêineres DEL_ARRAY de ponteiros para PLAYER_INJURY e PLAYER_BAN. O marcador de elenco 22721556 coincide com a tabela de ACTUAL_PLAYER nessa amostra.

| Coleção | Tabela em B | Ponteiro do vetor | Contagem | Tabela nativa | Exigida pelo editor |
|---|---|---|---|---|---|
| PLAYER_INJURY | +12 | +16 | +20 | 0x015E9848 | 0x015E9858 |
| PLAYER_BAN | +24 | +28 | +32 | 0x015E9884 | 0x015E9894 |

As instruções 0x00D2130A e 0x00D21317 instalam as tabelas. Os laços em 0x00D21060 e 0x00D21100 acessam o vetor em +4 relativo à coleção, usam passo de quatro bytes e comparam o índice com o byte em +8. A comparação nativa desses laços é assinada. O FMRTE lê Byte sem sinal e testa apenas se é diferente de zero. Os testes 128–255 verificam o código gerenciado, sem pressupor que sejam quantidades válidas.

O valor exigido por cada comparação aponta para dentro da tabela correspondente. Não foi encontrada ocorrência literal de nenhum dos dois inteiros esperados em little-endian no arquivo analisado. A ausência de literais não exclui cálculo durante a execução. Os endereços de tabela demonstrados vêm das atribuições e dos descritores RTTI, não da busca por constantes.

**O que a remoção faz.** Se o marcador coincidir, o editor grava zero na contagem. Não percorre registros, não libera os elementos, não zera o ponteiro do vetor e não altera prazos, gravidade, competições ou motivos. Não há confirmação de que o jogo mantenha o resultado após atualização ou recarga.

## 4. Interface e operações individuais

116 → 129 instala personInformation. 420 aplica as chaves 9700 e 9701. Em 422/00B4 e 00E7 um getter verdadeiro marca e mostra a caixa. Falso a oculta. A inscrição de CheckedChanged em 397/2E3A e 2EF0 liga chk_Ban a 424 e chk_Injury a 425. Em ambos, IL_0011 passa Checked ao setter. Desmarcar altera o objeto local. Remarcar não recupera a contagem anterior e pode deixar a aparência divergente do valor que será salvo.

131/003A despacha save virtual para 423. A chamada 423/0156 executa 749. Os bytes são gravados mesmo sem edição se as comparações passarem. O salvamento relê a raiz e os marcadores, mas não relê as contagens. Se a carga falhou por marcador divergente e o marcador passar na gravação, o zero inicial pode ser escrito. Se o estado do jogo mudou entre os dois momentos, o valor antigo pode substituir um mais recente.

## 5. Elenco, coletivo e efeitos indiretos

120 → 1138 → 1052/1053 constrói o painel do clube e as listas. 1077 chama 1078. Este lê o total em equipe +184 e a base dos ponteiros em +180. Para N positivo aloca N elementos. Com N ≥ 200 o preenchimento é pulado. Abaixo desse limite percorre os N índices e instancia 744 somente se 787 aceitar o marcador de jogador. Não há chamada ao construtor híbrido 746 nesse caminho. Um ponteiro rejeitado deixa a posição nula. Não se pode garantir a inclusão de todos os híbridos no plantel.

| Ação | Evento em 1136 | Setter em IL_0062 | Gravação |
|---|---|---|---|
| Curar Equipa | IL_076E | 1144 → 718(false) | 1144/0085 → 749 |
| Rem. Suspensões | IL_07E7 | 1145 → 720(false) | 1145/0085 → 749 |

As ações usam a equipe selecionada. Sem seleção, lista ou array retornam. O RID 1141 exibe os N índices e ignora nulos. Os RIDs 1144 e 1145 testam i < N − 1 em IL_00AB–00AF. Com N = 1 não processam ninguém. Com N = 20 alcançam os índices 0 a 18 se todos forem válidos. A posição 19 pode ser um jogador real porque 1078 preenche até N − 1. Um nulo entre os índices visitados pode interromper o lote depois de escritas anteriores. Não há transação do elenco.

**Efeito cruzado.** Curar também pode regravar a suspensão armazenada e vice-versa. O RID 749 salva ainda Personality, Information, Positions, Attributes, Loan e Contract se presentes, além de ponteiros de identidade. Inclui o caminho de [Positions](../posicoes/README.md). Os outros consumidores diretos de 749 são 20, 423, 1085 e 1146. Assim a clonagem, a tela de movimentos e a inspiração do elenco também podem regravar os estados sem chamar os setters de remoção.

## 6. Falhas, verificação e reprodução

597 e 599 leem por 1411 sem exigir que a contagem recebida corresponda ao pedido. 605/001F chama BitConverter.GetBytes(Int16), assinatura 00011d0506 da referência 0x0A00025F. 1412 subtrai um do comprimento de dois bytes e solicita apenas um byte. O retorno nativo é descartado. 749/0039 e 0061 descartam as contagens, sem confirmação ou restauração. A mensagem de salvamento da janela não valida os efeitos.

Na raiz, use as duas árvores indicadas e a amostra com o hash acima. O segundo comando reproduz a parte gerenciada e usa o CSV nativo já extraído.

```sh
python tools/lesoes.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping --fm /caminho/fm.exe
python tools/verificar_lesoes.py
```

O [extrator](../../tools/lesoes.py) confere a imagem, as instruções CIL, idiomas, assinatura e evidência PE/RTTI. O [verificador](../../tools/verificar_lesoes.py) interpreta os RIDs 717–720 e os prefixos de 747 e 749 até IL_0062 em memória sintética. Cobre 512 combinações de campo e byte, 512 cenários de perfil, tipo, marcadores de leitura e escrita e remoção, oito falhas de escrita e o caso nativo de 52395. Confere também os limites de laço e as rotas de elenco. Não executa WinForms ou o jogo. As divergências ficam documentadas para a modernização.
