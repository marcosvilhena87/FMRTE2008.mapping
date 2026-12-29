# Fase 03 — Pesquisa, indexação e resolução de entidades

O resultado de uma pesquisa muda de significado conforme a interface. Em frmMain, a linha contém um índice e uma categoria. Em searchForm, o valor devolvido é um inteiro sem categoria e pode ser um índice de equipe, um ponteiro de nome ou um ponteiro de pessoa. Essa diferença explica por que um resultado válido no diálogo pode falhar ao chegar à central de clonagem.

## Evidência e cobertura

A fonte primária é o [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. A única contribuição externa do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foi o leitor CIL com suas dependências. As regras abaixo foram obtidas das instruções e metadados do editor. Não houve alteração do programa nem leitura de uma partida.

O [inventário](metodos.csv) cobre os 270 métodos declarados diretamente pelos dez tipos pedidos, mais 57 métodos de integração. Inclui rotinas de contexto sem afirmar que todas são executadas durante uma consulta. A chave de uma instrução é o par RID decimal e IL hexadecimal. O token e a listagem integral em [cil/listagens](../cil/listagens) constam do inventário.

| Projeção | Instruções | Conteúdo |
|---|---:|---|
| [Principal](principal.csv) | 6.237 | frmMain |
| [Entidades](entidades.csv) | 5.695 | searchForm, Players, Persons, Clubs, Teams, Nations, Leagues, PlayersList e Common |
| [Pontes](pontes.csv) | 1.963 | Inicialização, comparação, construtores, consumidores e links |
| [Controles](controles.csv) | 4.169 | 14 implementações de load |

Cada linha conserva opcode, operando, símbolo disponível, início do bloco, regiões protegidas e sucessores no fim do bloco. Para as exceções, cruzar o token com [excecoes.csv](../cil/excecoes.csv). As [dependências](dependencias.csv) registram referências diretas a MethodDef, inclusive criação de objetos e delegados. Um ldftn registra o endereço de um método, sem garantir sua execução. Os [eventos](eventos.csv) mostram o padrão ldftn, newobj, add. O receptor é a referência ou instrução observada duas posições antes de ldftn. A [matriz global](../cil/matriz.csv) permite verificar entradas fora deste recorte.

## 1. Formação dos índices

O RID 585 inicia Teams (590 → 607), Leagues (591 → 608), Players (587) e Persons (586 → 609). Players recebe a referência diretamente. As outras três rotas dependem da conclusão de varreduras. Os inicializadores independentes de Nations (588 → 610 → 506) e Clubs (589 → 606) existem, mas 588 e 589 não têm chamador nem delegado identificado na imagem. Isso importa porque vários nomes de métodos mencionam clubes ou países enquanto a coleção percorrida é Teams.

| Domínio | Valor que entra | Conversão observada |
|---|---|---|
| Players | Índice de jogador | 780 lê a entrada de quatro bytes. 781 soma 236 ao ponteiro base. As buscas inversas são 772 e 773, respectivamente |
| Persons | Posição na coleção compacta | 1184 e 1185 recuperam o índice original de coachsIndexs. 1183 lê o ponteiro correspondente |
| Teams | Índice de equipe | 999 devolve a equipe. 1000 segue OffsetClubPtr. 1002 procura a primeira equipe do clube e 1003 compara o ponteiro da equipe |
| Nations | Ponteiro de país | 515 compara com a lista própria. A equivalência com o índice de Teams não está demonstrada |
| Leagues | Ponteiro de liga | 297 resolve o índice. 294 executa o caminho inverso |

1174 lê ponteiro e tamanho em +4 e +8 e chama 1176. Este limpa e recria coachsIndexs, lê cada marcador por dupla indireção e guarda o índice original nos três casos aceitos. Apesar do nome listAllStaffIds, os números armazenados são posições. Por exemplo, se apenas as posições 3 e 8 forem aceitas, a segunda linha da lista compacta aponta para 8. O ID de um técnico é obtido separadamente por 1182 em +20. O de jogador é lido por 759 em +256.

Os [21 laços identificados](limites.csv) testam `i < tamanho - 1`. Para tamanho 1 não visitam nenhuma posição e para tamanho 3 visitam 0 e 1. O CIL não estabelece se a última entrada é sentinela. Os RIDs 1184 e 1185 percorrem toda a coleção compacta, já limitada por 1176. A busca por nome percorre as coleções linearmente. Não foi identificado índice textual persistente nesse fluxo.

PlayersList representa o elenco de uma equipe. Nation e Club o constroem em 519/IL_007F e 1053/IL_01CB. 1078 lê tipo e quantidade em bytes. Se a quantidade for positiva, aloca o vetor e lê a referência da lista antes de testar o limite 200. Só preenche entre 1 e 199, em passos de quatro bytes. O teste 787 exige OffsetPlayer. Um ponteiro rejeitado deixa sua posição vazia. Com 200 ou mais, o vetor fica alocado sem preenchimento.

## 2. Pesquisa principal

84/IL_068F liga o botão ao RID 89. Ele limpa listSearchResult antes de verificar loadComplete, testa Int32.TryParse e escolhe 94 para um inteiro ou 95 para texto. O catch de 89 cobre o despacho síncrono. Depois, a lista vem para frente. Um número fora da faixa de Int32 segue a busca textual.

| Grupo | ID em 94 | Nome em 95 | Conclusão | Categoria |
|---|---|---|---|---|
| Jogadores | 92 → 774 | local 1 → 101 → 106 → 775 | 98 | p, 112 |
| Equipes | 91 → 984 | local 0 → 102 → 107 → 982 | 99 | c, 99 |
| Comissão | 93 → 1184 | local 2 → 103 → 104 → 1185 | 96 | s, 115 |

Por ID, a ordem é a da tabela. Cada busca para no primeiro acerto da sua coleção. Um ID coincidente em categorias diferentes pode gerar múltiplos resultados. 984/IL_000B chama 997, que lê Clubs.OffsetClubID sobre a entrada de Teams. Os métodos independentes 981 e 983 não têm chamadas identificadas. A rota de países 90 → 514 e os métodos 100 → 105 → 513 e 97 também existem, mas 90, 100 e 97 não são ligados ao fluxo observado. As seleções podem aparecer no grupo de equipes.

**Jogadores.** 775 chama 764. Uma palavra é comparada com primeiro nome, sobrenome e nome comum. Para várias, a primeira testa o primeiro nome e as restantes são concatenadas sem espaços para testar o sobrenome. A consulta integral ainda pode casar com o nome comum. 770 rejeita o valor sentinela OffsetNames e segue o ponteiro até 595. Este lê duas vezes o comprimento da consulta em bytes, decodifica Unicode e usa `\b` seguido do texto sem escape em expressão regular sem distinção de caixa. A janela lida limita a comparação. Metacaracteres podem mudar o resultado ou invalidar a expressão. O construtor da expressão vem antes de CloseHandle, sem finally local. O texto do resultado combina nome comum e nome completo entre parênteses.

**Equipes.** 982 descarta o resultado de Split e aplica StartsWith com StringComparison 3 (InvariantCultureIgnoreCase) ao nome longo ou curto. Se o longo for vazio, usa o curto. Para evitar duplicatas, testa o par formado pela primeira equipe do clube e o nome, mas adiciona o índice percorrido com o nome. Se o primeiro índice for diferente, a comparação pode falhar em eliminar repetições.

**Comissão.** 1185 usa a mesma comparação de prefixo. Uma palavra testa primeiro nome, sobrenome ou nome comum. Com várias, procura um prefixo do primeiro nome e passa a testar os termos seguintes contra o sobrenome. Mais de um termo compatível pode inserir novamente a mesma pessoa. Exibe o nome comum quando preenchido, senão o nome completo. Não há ordenação global explícita por relevância.

### Concorrência e falhas

95 define searchStarted, máximo 3 e valor zero, substitui searchMutex e cria três BackgroundWorkers locais. Inicia jogador, equipe e comissão em IL_00EB, IL_00F1 e IL_00F7. A ordem de término é livre. Os RIDs 106, 107 e 104 leem txtSearch.Text em IL_0006 durante a execução e alteram a mesma lista com BeginUpdate, Add e EndUpdate. O RID 86 desabilita CheckForIllegalCrossThreadCalls. O texto não é congelado no clique.

As conclusões 98, 99 e 96 usam WaitOne em IL_0006, Increment em IL_0013 e ReleaseMutex em IL_006C. Quando o valor iguala o máximo, mostram searchFinished e ocultam a barra. O mutex protege esse trecho, sem cobrir a montagem das linhas. Não há finally para liberá-lo, leitura de Error ou Cancelled, cancelamento da geração anterior ou identificação da consulta nos resultados. Uma conclusão pode contar mesmo com falha. Pesquisas sobrepostas podem misturar texto, linhas ou progresso. São riscos estáticos, sem ocorrência medida em Windows.

## 3. Diálogo searchForm

498 registra os eventos. 483 e 494 retornam sem ação. 484 verifica loadComplete e usa TryParse para selecionar 485 ou 486. Captura exceções síncronas e controla a visibilidade pela contagem devolvida. O enum SearchType foi conferido na tabela Constant do TypeDef 28.

| Valor original | Por texto | Por ID | Conteúdo de returnObj em caso de sucesso |
|---|---|---|---|
| 0 ClubsNames | 493 → 982 | 492 → 984 | Índice Teams com 1004 falso |
| 1 PlayerFirstName | 491 → 777 | zero | Ponteiro do primeiro nome |
| 2 PlayerSecondName | 491 → 778 | zero | Ponteiro do sobrenome |
| 3 PlayerCommonName | 491 → 779 | zero | Ponteiro do nome comum |
| 4 Players | 490 → 775 e 1185 | 489 → 774 e 1184 | Ponteiro ajustado por 781 ou ponteiro de comissão por 1183 |
| 5 Clubs | Cancelar | Cancelar | Nenhum |
| 6 Nations | 488 → 982 | 487 → 984 | Índice Teams com 1004 verdadeiro |

Os modos 0 e 6 filtram depois da pesquisa e devolvem a contagem anterior ao filtro. Assim, uma equipe encontrada e rejeitada pode deixar uma lista visível e vazia. O modo 0 aceita qualquer marcador que não seja de seleção, inclusive desconhecido. 488 e 493 releem a caixa de texto. Nos modos 1 a 3, 486 salta para IL_0052 sem reconstruir os resultados. 484 esconde a lista com contagem zero, mas isso não garante a limpeza da seleção anterior.

495 usa SelectedIndex maior que −1 para consultar searchResults, encaixota Int32 em returnObj e retorna OK. Sem seleção, cancela, assim como 496. Os [12 consumidores](dialogos.csv) mostram o contrato efetivo.

| RIDs | Uso e dependência |
|---|---|
| 228, 229 | Afiliações principal e secundária, modo 0 explícito, 999 → 1000 |
| 257–259, 416–418 | Edição dos três nomes de técnico e jogador, com os ponteiros dos registros de nome |
| 550 | Relação com pessoa, modo 4, grava a referência e consulta nomes via Persons |
| 551, 552 | Relações com seleção e clube, modo 6 e padrão 0, 999 → 1000 |
| 1084 | Clonagem, modo 4, chama 773 em IL_0048 e 769 em IL_004F sem testar −1 entre ambos |

**Risco de clonagem.** O modo 4 inclui técnicos. Se 773 não localizar o ponteiro entre jogadores, o índice −1 alcança a leitura do nome. A ausência da guarda é confirmada. O efeito concreto depende do ponteiro e da memória da partida.

## 4. Seleção, navegação e histórico

A linha principal é um `KeyValuePair<string, KeyValuePair<int32, char>>`. Key é o texto. O par interno contém índice e categoria. Em 84, os vínculos IL_0749, IL_0437 e IL_057E separam três eventos.

1. 108 ignora seleção ausente e cabeçalho z (122). Copia o item para listItems e envia a lista temporária para trás.
2. 167 lê o índice e a categoria com 111 e 112, que têm alternativas zero e espaço, e chama 110 em IL_0036. A inclusão por 108 por si só não chama 110.
3. 110 guarda o Name do nó selecionado, limpa a árvore e os rótulos, usa o índice decimal como chave da raiz, expande e chama 109 em IL_0C76. Este tenta reencontrar a página anterior pelo nome entre os filhos. Na falta dela, seleciona o primeiro filho da primeira raiz, se existir.
4. 116 usa um dicionário e switch de 21 chaves. Uma chave desconhecida segue o caminho de limpeza. Os auxiliares 117–130 interpretam o Name do pai, descartam os controles anteriores e carregam o controle da página. A [matriz das 29 entradas](paginas.csv) associa chave, tradução, ramo, modo, auxiliar e implementação concreta de load. Uma célula de modo vazia indica ausência de constante imediatamente antes da chamada.

| Entrada de 110 | Resolução | Páginas |
|---|---|---|
| p | IL_058A → 780 → Player | Dados, atributos, posições, movimentos, contrato, relações e clonagem |
| s | IL_00AB → 1177 e IL_00B2 → 1183 → Coach | Varia conforme o subtipo abaixo |
| c | IL_09F5 → 1005, depois 999 | Clube com detalhes, elenco e afiliações ou seleção com detalhes e elenco. z não abre página |
| n | IL_0955 → 999 → Nation | Detalhes e elenco |
| l | IL_0BBE → 294 → League | Classificação se Standings existir em IL_0C00 |

### Comissão e jogadores-técnicos

| Marcador de Persons | 1177 | Destino de 110/IL_030A | Páginas |
|---|---:|---|---|
| OffsetStaff | 0 | IL_0320 | Dados técnicos, atributos técnicos, contrato e relações |
| OffsetPlayerStaff | 1 | IL_0457 | Dados híbridos, atributos técnicos e de jogador, posições, movimentos, contrato e relações |
| OffsetGamer | 2 | IL_03D1 | Dados técnicos, atributos técnicos e contrato |
| Outro | −1 | Padrão | Sem conjunto específico de páginas |

O enum de interface do TypeDef 35 usa Player 0, PlayerStaff 1 e Staff 2. Em 116, relações híbridas recebem 1, enquanto dados, atributos, posições, movimentos e contrato híbridos recebem 2. Os controles 394 e 1133 usam 2 para alcançar Persons. 19 e 422 distinguem o caminho pelo modo não zero. Portanto, trocar todos os valores 2 por 1 alteraria a resolução. A chave playerStaffPrefMoves grava playersPrefMoves em currentPage. Não foi encontrada leitura desse campo. A restauração usa o Name do nó.

### Histórico e atalhos

listItems conserva as linhas adicionadas na janela, sem deduplicação identificada. 1142 e 1143 também acrescentam jogadores da grade individualmente ou em lote. A célula 0 fornece o ponteiro base para 772 e a célula 1 fornece o texto. Não há teste de −1 antes da inclusão. 166 limpa as duas listas. 132 não limpa explicitamente listItems, o que deixa por verificar a validade de índices após recarga. Não foi encontrada persistência desse histórico em disco. 170 e 171 seguem NextNode e PrevNode entre irmãos da árvore, sem percorrer uma pilha de entidades.

1090 desativa o clique do título, 1091 prepara n e 1092 recebe c ou l. 60 exige Clickable e índice diferente de −1 antes de chamar 110. Os vínculos usam 1002 para localizar equipe a partir do clube e 297 para a liga. Esses atalhos podem abrir a árvore sem criar linha no histórico.

### Tela atual

169 exige gameLoaded e obtém de 1098 uma referência usada como ponteiro. A ordem dos testes é decisiva.

| IL de 169 | Consulta | Se houver correspondência |
|---|---|---|
| IL_0011 | 1003, equipe | 1005 deve retornar c. Qualquer outro tipo salta para IL_006D |
| IL_0030 | 773, jogador ajustado | Abre p |
| IL_0045 | 515, país | Abre n |
| IL_005A | 297, liga | Abre l |

Cada linha posterior só é alcançada se a anterior devolver −1. Não há consulta a Persons. Uma seleção já reconhecida como equipe encerra o fluxo sem abrir n. Se o caminho de 515 for alcançado e produzir um índice, 110 o aplica a Teams. Há duas questões independentes para validar em partida, a disponibilidade de Nations na carga normal e a correspondência entre as posições das duas listas.

## 5. Comparação das builds

Os valores abaixo vêm dos [seletores originais](../memoria/seletores.csv) e dos [77 campos lidos no recorte](perfis.csv). As referências são decimais salvo a linha hexadecimal. A tabela não pressupõe que o conteúdo de memória seja igual em duas partidas.

| Origem | 8.0 · 44497 | 8.0.1 · 48774 | 8.0.2 · 52395 | 8.0.2 · 52512 |
|---|---:|---:|---:|---:|
| Players 758 | 39714916 | 28339108 | 28437836 | 28437836 |
| Persons 1175 | 22395140 | 22553460 | 22634196 | 22634196 |
| Teams 996 | 22395148 | 22553468 | 22634204 | 22634204 |
| Leagues 293 | 22399872 | 22558192 | 22638928 | 22638928 |
| Nations 505, alternativo | 22399928 | 22558248 | 22638984 | 22638984 |
| Clubs 969, alternativo | 22395132 | 22553452 | −1 | 22634188 |
| Tela 1098, hex | 023DD7CC | 019043DC | 0191C57C | 0191C57C |
| OffsetNation | 22606716 | 22767268 | 22848852 | 22848868 |
| OffsetStaff | 22501220 | 22661292 | 22742756 | 22742772 |
| OffsetPlayerStaff | 22721572 | 22882132 | 22977756 | 22977772 |
| OffsetGamer | 22491308 | 22651372 | 22732836 | 22732852 |

Entre 52395 e 52512, apenas os quatro últimos marcadores mudam no conjunto de campos comparado, todos em +16. O uso do perfil errado pode excluir técnicos em 1176 e mudar a identificação de seleções em 1004 e 1005. O retorno −1 de 969 na 52395 pertence ao carregador independente de clubes. A pesquisa comum usa Teams. Não se pode inferir desse retorno isolado que a pesquisa de clubes falhe na 52395.

## 6. Reprodução e pendências

Na raiz, executar com Python 3 sem otimização.

```sh
python tools/verificar_pesquisa.py
python tools/pesquisa.py --original /caminho/FMRTE.exe /caminho/FM2008.mapping
```

O [verificador](../tools/verificar_pesquisa.py) regenera os CSVs em pasta temporária, verifica vínculos, cobertura e despachos e interpreta as instruções dos RIDs 1177, 1004, 1005 e 169 com memória ou retornos simulados. São 40 testes de classificação nas quatro parametrizações e oito caminhos de tela. A segunda linha usa o [extrator](../tools/pesquisa.py) para conferir SHA-256, deslocamentos IL, opcodes, operandos e os dois enums contra a imagem e regravar os CSVs. Sem argumentos, ele usa apenas o acervo versionado.

Para homologação em cada build, registrar o índice e ponteiro da última posição das listas, comparar país aberto pela equipe e pela tela atual, verificar a seleção de técnico no diálogo de clonagem, repetir consultas rápidas com textos distintos e observar a lista após recarregar outra sessão. Também testar nomes compostos, metacaracteres e filtros que removam o único acerto. O resultado desses ensaios permanece em aberto. Nenhum dos desvios foi corrigido no original.
