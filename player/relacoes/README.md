# Fase 04.8 — Relations e Relation

**Salvar a tela pode mudar relações que o usuário não editou.** A tela regrava cada linha. Equipes favoritas e relações desconhecidas podem voltar como (0, 0). Uma seleção nacional representada por equipe pode passar de (4, 25) ou (4, 72) para (2, 70) mantendo o ponteiro da equipe. O editor original não foi modificado.

## Evidência

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

Os [134 métodos](metodos.csv) contêm [8.058 instruções CIL](cil.csv) conferidas com a imagem. Use RID e IL como chave. Cada instrução inclui bloco, operando, símbolo, região protegida e sucessores no fim de bloco. [Referências](referencias.csv) reúne os usos textuais de relation nos corpos, inclusive literais. O despacho virtual é explicado abaixo. Os resultados descrevem código do editor e simulação local. Não houve execução do jogo, persistência em partida ou identificação nativa dos bytes desconhecidos.

## 1. Coleção e proprietários

Relations (0x0200004A) tem cinco métodos, RIDs 1317–1321. Armazena pointer, totalRelations e RelationsList, tokens 0x040005A7–A9. Relation (0x0200004B) tem onze métodos, RIDs 1322–1332. Cada objeto guarda seu próprio endereço pointer (0x040005AA) e quatro valores. Os controles homônimos em minúsculas são outros tipos, 0x02000044 e 0x02000021.

D representa a leitura Int32 do RID 599. P é o ponteiro recebido pelo carregador, H o cabeçalho, B a base do vetor e N a contagem. Em todos os caminhos ativos a ordem é H, N = D(H + 8), B = D(H + 4). Não há guarda local contra H nulo antes dessas duas leituras.

| Proprietário | H | RID e chamadas de leitura | Construção |
|---|---|---|---|
| Player comum | D(P + 444) | 747/0186, 018F, 0199 | IL_01A3 |
| Player híbrido | D(P + 208) | 747/0124, 012D, 0136 | IL_013F |
| Coach comum | D(P + 208) | 1232/010C, 0115, 011E | IL_0127 |
| Coach híbrido, subtipo 1 | Sem carga nesse ramo | 1232/0027–0095 | Salta para IL_0214 |
| Treinador humano, subtipo 2 | Sem carga | 1232/020F | Atribui null |

A tela do híbrido usa Player, não o ramo de Coach. O modo reduzido de Player em 747/0087 pula a coleção. O campo Persons.OffsetCoachRelationsPTR recebe 208 nos RIDs 1170–1173, mas os carregadores usam literais. Os getters 741 e 742 desreferenciam Relations sem guarda local. O deslocamento 444 é relativo ao P original. Para resultados de pesquisa, 781 já soma 236 ao ponteiro de jogador, portanto não se deve aplicar o mesmo ajuste duas vezes.

### Contagem, alocação e ciclo de vida

* 1319/0007–000C compara N com 200 de forma assinada. N entre 0 e 199 chama 1320. Zero produz array vazio. Para 199, o último elemento começa em B + 1584.
* N ≥ 200 resulta em total zero, lista nula e pointer −1. A coleção inteira é descartada pelo editor, sem truncamento para 199. Um N negativo alcança newarr em 1320/000E antes do teste de quantidade positiva e pode lançar exceção.
* 1320/0025–003B instancia o RID 1330 em E = B + 8 × i. O construtor chama 1331. Criar esses objetos gerenciados apenas representa registros já existentes.
* 1321 ignora lista nula, pointer −1 e elementos nulos. Percorre totalRelations e chama 1332. Não há chamada direta a 1321 nos corpos originais. O setter de contagem 1318 também não tem chamadores diretos e não redimensiona o array.

## 2. Registro de oito bytes

| Delta em E | Campo e token | Tipo | Leitura 1331 | Escrita 1332 |
|---|---|---|---|---|
| +0 a +3 | referencePtr 0x040005AE | Int32 | IL_0033 → 599 | IL_0048 → 603 |
| +4 | type1 0x040005AB | Byte | IL_000B → 597 | IL_000E → 605 |
| +5 | Significado indeterminado | 1 byte | Ausente | Ausente |
| +6 | type3 0x040005AC | Byte | IL_0019 → 597 | IL_0022 → 605 |
| +7 | value 0x040005AD | Byte | IL_0027 → 597 | IL_0036 → 605 |

Ordem efetiva tanto na leitura quanto na escrita — +4, +6, +7 e +0. O byte +5 permanece intacto. Não há evidência para chamá-lo de preenchimento ou atribuir-lhe uma função. O endereço E permanece no objeto. A troca de referência substitui o alvo dentro do registro.

A [auditoria](auditoria.csv) cobre 4 builds × 3 rotas × (3 leituras estruturais + 4 leituras e 4 gravações de uma entrada). São 84 leituras e 48 escritas projetadas. Não são operações observadas em partida. Para N entradas válidas são 3 + 4N leituras estruturais e de dados e até 4N escritas pela tela, excluindo buscas auxiliares de nomes.

## 3. Tipos e intensidade

O RID 546 preenche oito opções com as chaves 6004–6011. 553 decodifica type1 e type3. 554 e 555 codificam o índice escolhido. Consulte [tipos](tipos.csv), [idiomas](idiomas.csv) e [conversões](conversoes.csv). Os pares abaixo seguem a ordem type1, type3.

| Índice | Significado na tela | Entrada reconhecida | Par ao salvar | Intensidade na carga |
|---:|---|---|---|---|
| 0 | Pessoa favorita | (3,1) | (3,1) | Exibida |
| 1 | Pessoa indesejada | (3,2) | (3,2) | Exibida |
| 2 | Clube favorito | (1,3) | (1,3) | Exibida |
| 3 | Clube indesejado | (1,4) | (1,4) | Exibida |
| 4 | País favorito | (2,70) ou equipe nacional (4,25/72) | (2,70) | Oculta |
| 5 | Equipe favorita | Equipe não nacional (4,25/72) | (0,0) | Texto vazio |
| 6 | Outra nacionalidade | (2,9) | (2,9) | Oculta |
| 7 | Desconhecido | Demais casos | (0,0) | Depende do ramo |

O teste 553/0242–0247 usa 1003 e 1004 para distinguir equipes nacionais. Os subtipos 25 e 72 são aceitos pelos mesmos testes. O significado nativo da diferença entre eles permanece em aberto. A matriz cobre os 256 subtipos de cada família 0–4, com dois resultados de classificação para a família 4. A família 0 representa também o desvio padrão de 5–255, testado separadamente. A coluna codigos_iguais não avalia valor ou ponteiro.

**Intensidade.** 558 anuncia 1/100. O evento Validated chama 559, que converte texto inválido ou valor ≤ 0 em 1 e limita valores acima de 100. O salvamento chama 556 diretamente, que usa Byte.Parse e devolve zero para vazio ou erro. Sem validação, 101–255 são aceitos. Para país em controle novo, o valor não é preenchido. Para equipe, 553/02D8 limpa o texto. Assim o valor oculto pode ser zerado. Ao trocar de categoria, um texto anterior também pode ficar oculto e ainda ser gravado. Não há evidência de que zero exclua o registro.

## 4. Pesquisa, tela e navegação

110 cria os nós da árvore. 116/01DE, 0206 e 022E encaminham respectivamente os modos 2, 1 e 0 a 122. Este substitui o painel e despacha load para 1154. O modo 0 usa 780 → 744, o modo 1 usa 1183 → 746 e o modo 2 usa 1183 e 1177 → 1231. Para cada elemento não nulo 1154 chama 553 e adiciona um controle. 1151 é vazio. 553 chama 546 duas vezes, diretamente e via 545. O segundo preenchimento e a interpretação ficam dentro de um bloco cujo tratamento em IL_0307 descarta a exceção. Uma linha incompleta pode chegar ao painel.

| Alvo | Pesquisa por nome e ID | Resultado aceito por 495 | Atualização |
|---|---|---|---|
| Pessoa | 550, modo 4, 490 e 489 | 781 para jogador ou 1183 para comissão | 550/004C → 1329 |
| País | 551, modo 6, 488 e 487 | Índice de equipe nacional → 999 → 1000 | 551/0056 → 1329 |
| Clube | 552, modo padrão 0, 493 e 492 | Índice de equipe não nacional → 999 → 1000 | 552/004F → 1329 |

O modo 4 consulta jogadores e comissão, apesar do texto 6014 mencionar jogador. O nome comum vem de 1189, com alternativa 1187 e 1188. Na carga, um espaço isolado pode levar à chave 6019, ausente no XML inglês. 627 devolve texto vazio nesse caso. A chave 6009 permanece em inglês no XML português. País usa 509, clube usa 974 e equipe usa 1001. A classificação 1003 percorre índices menores que tamanho − 1 e pode retornar −1. 553 passa esse retorno a 1004 sem verificar o índice. Não foi comprovado se a última posição é sentinela.

| Build | Inicializador Teams | Marcador OffsetNation | OffsetClubPtr |
|---|---:|---:|---:|
| 44497 | 993 | 22606716 | 56 |
| 48774 | 994 | 22767268 | 56 |
| 52395 | 992 | 22848852 | 56 |
| 52512 | 991 | 22848868 | 56 |

O [perfil](perfis.csv) diferencia o marcador comparado com o primeiro inteiro da equipe de um deslocamento de campo. A classificação pode mudar conforme a build, embora o registro de relação mantenha oito bytes.

**Troca de alvo.** 548 altera relType, rótulos e visibilidade. Pode limpar o nome sem substituir referencePtr. Somente uma pesquisa confirmada chama 1329. Cancelar após trocar de pessoa para clube pode deixar um endereço de pessoa com códigos de clube. O nome é somente leitura em 561/0276. O RID 544 exibe o aviso 6012 para índices 5 e 7. 549 impede a seleção nesses casos, mas 557 não impede o salvamento. Ver os [sete eventos](eventos.csv).

## 5. Edição, criação, remoção e clonagem

| Operação | Comportamento comprovado |
|---|---|
| Alterar tipo ou intensidade | 557 atribui type3, type1 e value e chama 1332 em IL_0039. |
| Substituir alvo | 550–552 alteram o objeto após confirmação. O ponteiro é gravado por último. |
| Criar ou excluir entrada nativa | Não foi encontrado fluxo de alocação, compactação, mudança de B ou atualização de N. |
| Marcar desconhecido | Escreve códigos zero no mesmo lugar. O ponteiro pode permanecer. Não comprova remoção. |
| Clonar | 1085/002B–003E constrói dois Player com o mesmo ponteiro do destino. O local 2 conserva o segundo destino em IL_0040. O local 3 recebe currentP em IL_0042–0047. IL_00F2–00F7 atribui a coleção do destino a currentP, conforme a [revisão de 04.13](../consolidacao/README.md). Não copia relações da origem. |

A gravação gráfica segue 131/003A → 1155 → 1152/0032 → 557 → 1332. As duas chamadas a commonUserControl.save são virtuais. Não há detecção de alteração por linha. Os métodos gerais 749 e 1233 não chamam o salvamento de relações. Isso também explica por que 1085/0304, ao chamar 749, não transfere os vínculos da origem.

Cada escrita de 1332 descarta a contagem retornada por 605 ou 603. Uma falha sem exceção pode combinar tipos novos com referência antiga. Não há releitura, transação ou restauração local. A mensagem de salvamento da janela não comprova persistência.

## 6. Reprodução e limites

Execute a partir da raiz com as duas árvores originais. O segundo comando funciona também com o inventário e os CSV publicados, reutilizando os textos exportados.

```sh
python tools/relacoes.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping
python tools/verificar_relacoes.py
```

O [extrator](../../tools/relacoes.py) interpreta os desvios de 553 até a definição do índice, simulando a classificação nacional. O [verificador](../../tools/verificar_relacoes.py) compara 65.792 decisões com uma tabela independente, interpreta 1331 e 1332 em 3.072 ciclos com todos os valores do byte +5, injeta 48 falhas sem exceção e verifica seis limites de contagem e nove cenários de intensidade por modelo. Os testes não executam WinForms. A sequência real dos eventos, a semântica de códigos não reconhecidos e a persistência nas quatro versões continuam pendentes de validação dinâmica. Nenhuma correção foi aplicada.
