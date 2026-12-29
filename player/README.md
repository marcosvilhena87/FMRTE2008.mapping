# Fase 04 — Player no FMRTE 2008 original

A [auditoria final da Fase 04.13](consolidacao/README.md) consolida as doze especializações e distingue cobertura estática de homologação em partida.

**Conclusão principal.** Salvar os dados pessoais pode regravar posições, atributos e contratos mesmo quando o usuário alterou apenas o nome. O caminho 423 → 749 → 845 chega a uma inversão comprovada entre os bytes de meia-atacante central e direito. Para jogadores-técnicos há ainda uma diferença entre as bases usadas na leitura e na gravação da identidade. As rotinas originais foram preservadas. A correção fica para a modernização.

## 1. Fonte e rastreabilidade

Imagem do [FMRTE2008](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram necessários apenas o leitor CIL e suas dependências para a conferência. O inventário, o fluxo e os valores de perfil vêm da imagem e das fases anteriores deste repositório.

| Conjunto | Métodos | Instruções | Critério |
|---|---:|---:|---|
| [Player](player.csv) | 33 | 527 | Todo o TypeDef 0x0200002F, RIDs 717–749 |
| [Componentes](componentes.csv) | 287 | 3.765 | Todos os métodos dos sete tipos referenciados pelos campos públicos e de Relation |
| [Resolução](resolucao.csv) | 33 | 645 | Ponteiros, coleções, seletores e primitivas de memória |
| [Interface](interface.csv) | 40 | 5.237 | Consumidores e rotas complementares de tela, edição e gravação |
| **Total sem duplicação** | **393** | **10.174** | Conferido contra o executável |

Consultar o [índice de assinaturas](metodos.csv) pelo RID decimal. O par RID/IL identifica uma instrução. Cada linha contém bloco, opcode, operando, símbolo quando resolvido, regiões try e sucessores no fim do bloco. As listagens ficam em [cil/listagens](../cil/listagens), as cláusulas em [excecoes.csv](../cil/excecoes.csv). O [grafo de dependências](dependencias.csv) conserva o token declarado pelo CIL na forma de RID e explicita dois despachos virtuais de Loan dentro de Player. O campo vazio não exclui outros despachos virtuais.

Os [193 usos externos](consumidores.csv) são referências diretas a membros de Player distribuídas por 21 métodos, incluindo acessos repetidos. Os [20 vínculos de eventos](eventos.csv) apontam também para locais de registro fora do recorte. Não representam contagens de execução.

## 2. Representação e ciclo de vida

FMRTE.GameClasses.Player é uma classe pública derivada de System.Object que implementa System.IDisposable. Há [20 campos](campos.csv) e [14 propriedades](propriedades.csv). Os 13 campos privados guardam cinco ponteiros Int32, dois identificadores Int32, três strings, dois bytes de estado e o discriminador Int8. Os sete campos públicos são referências a objetos. Os deslocamentos abaixo pertencem às estruturas lidas pelo editor e não ao layout do objeto gerenciado.

| RIDs | Propriedades | Comportamento |
|---|---|---|
| 717–720 | IsInjured, IsBaned | Getter testa byte diferente de zero. Setter só zera um byte ativo quando recebe false |
| 721–724 | Pointer, PlayerID | Atribuição local. Trocar Pointer não recalcula os ponteiros dos componentes |
| 725–732 | FirstNamePointer, SecondNamePointer, CommonNamePointer, NationPointer | Referências numéricas, independentes do texto |
| 733–734 | NationID | Campo local. As referências externas encontradas estão em 1085. Não é preenchido por 747 nem gravado por 749 |
| 735–740 | FirsName, SecondName, CommonName | Strings locais. A grafia FirsName é original |
| 741–742 | RelationsPtr, RelationsTotal | Somente leitura, acessam Relations diretamente sem guarda local |

### Construtores

| RID | Assinatura | Valor de type | infoOnly efetivo | Usos diretos |
|---|---|---:|---|---|
| 744 | Player(int32 ptr) | 0 | false | 11 locais em 9 métodos |
| 745 | Player(int32 ptr, bool infoOnly) | 0 | true mesmo quando o argumento é false | Nenhum identificado |
| 746 | Player(int32 ptr, int8 type) | Segundo argumento | false | 19, 279, 422 e 1154 passam 1 |

Os três chamam 747 em IL_0010. O RID 745 nunca carrega ldarg.2. Em 747 o caso especial é type igual a 1. O valor 2 usado por alguns controles é um modo da interface, não o valor enviado por esses quatro locais ao construtor. A [matriz de páginas](../pesquisa/paginas.csv) registra essa diferença.

743 anula Information, Personality, Contract, Loan, Positions e Attributes e chama GC.SuppressFinalize. Mantém Relations, os ponteiros e as strings. 421 chama Dispose, zera novamente parte dos campos e descarta currentP. Em 110 a instância de jogador é descartada no finally em IL_094E. A liberação das referências gerenciadas não desfaz gravações no jogo.

## 3. Carregamento no RID 747

P representa o ponteiro entregue ao construtor. D(x) significa leitura Int32 no endereço x. O RID 780 obtém P pela entrada de quatro bytes da lista. 781 devolve P + 236 para resolução pelo ponteiro ajustado. As buscas inversas são 772 e 773. Para o híbrido, os consumidores de 746 obtêm P por Persons, RID 1183. Não se deve ajustar novamente P por conta própria.

| IL de 747 | Operação | Resultado |
|---|---|---|
| 0002–0062 | Guarda P, obtém B = D(P + 48), compara marcadores de suspensão e lesão | Bytes condicionais em B + 32 e B + 20 |
| 0062–0087 | Constrói PlayerInfo via 714, lê D(P + 256) | Information e playerID preliminar |
| 0087 | Se infoOnly, desvia para 01AD | Pula a criação dos outros seis componentes |
| 0094, 00A6 | Constrói Positions e PlayerAttributes | 843 e 957 usam 784 ou 785 |
| 00C0, 00D3 | Constrói Personality | 1178 ou 786 → 653 → 672 |
| 00DE–0118 | Constrói Contract e LoanContract, separa o híbrido | No híbrido carrega o contrato por 1181 e anula Loan |
| 0124–0144 | Relações do híbrido | Cabeçalho D(P + 208) |
| 014B–017F | Jogador comum, 367 e 368 | Contrato e empréstimo anulados individualmente se a carga falhar |
| 0186–01A8 | Relações do jogador | Cabeçalho D(P + 444) |
| 01AD–0255 | Resolve ID, nomes e país conforme o tipo | No híbrido substitui o ID preliminar. No comum sobrescreve uma atribuição intermediária a nationPointer |
| 025A até ret | Resolve os três textos | 771 e setters 736, 738 e 740 |

Na construção parcial, Relations fica nulo e 741/742 podem falhar se invocados. Uma nova chamada pública a 747 sobre uma instância existente pula a criação sem limpar explicitamente os componentes anteriores. Só os três construtores foram encontrados como chamadores diretos.

### Identidade, nomes e país

| Dado | Jogador, leitura | Híbrido, leitura | Gravação de 749, ambos |
|---|---:|---:|---|
| PlayerID | +256 | +20 após +256 | Ausente |
| Primeiro nome | +280 | +44 | +280 em IL_00E6 |
| Sobrenome | +284 | +48 | +284 em IL_00FE |
| Nome comum | +288 | +52 | +288 em IL_0116 |
| País | +316 | +80 | +316 em IL_012E |

Os RIDs 761–763 verificam a lista de jogadores antes da leitura e devolvem zero se a lista estiver zerada. Para um ponteiro de nome N, 747 e 748 passam N + 36 a 771. Se o argumento for 36, este retorna string vazia. Caso contrário, chama 594 sobre D(D(N + 36) + 8). Os botões 416–418 alteram o ponteiro e chamam 748. Escrever uma string local não atualiza o registro textual do jogo.

No caminho comum, 747/IL_0243 atribui D(P + 256) a nationPointer. IL_0255 substitui esse valor por D(P + 316) antes de qualquer leitura intermediária do campo. A sequência é redundante. Não demonstra que o país final esteja incorreto.

**Híbridos.** Os quatro destinos finais de 749 estão 236 bytes acima dos deslocamentos de leitura do mesmo P. Não há teste de type nesse método. Além disso, +48 é usado tanto como origem do bloco B quanto como ponteiro de sobrenome do híbrido. A dupla interpretação é verificável no CIL. Os marcadores condicionam o acesso aos bytes de estado. A validade desses endereços e o efeito em uma partida permanecem sem homologação.

## 4. Componentes e dados

A [matriz de pares](pares.csv) reúne 149 combinações de rotina de carga e campo de deslocamento. Cada registro de acesso contém IL do carregamento do offset, IL da chamada, RID da primitiva e campo ou acessor adjacente. O [inventário de memória](memoria.csv) registra também operações com literais e indireções. Sua coluna de contexto lista os offsets das oito instruções anteriores e não substitui a análise da pilha.

| Componente | Carga → gravação | Entradas na matriz | Conteúdo |
|---|---|---:|---|
| PlayerInfo | 715 → 716 | 40 | Dois layouts de 20 campos |
| Personality | 672 → 673 | 8 | Oito bytes de personalidade |
| Positions | 844 → 845 | 25 | Posições e novas posições |
| PlayerAttributes | 958 → 959 | 54 | Atributos de goleiro, técnicos, físicos e mentais |
| Contract | 356 → 357 | 14 | 12 escritos. Ponteiros de clube e jogador só lidos |
| LoanContract | 363 → 364 | 8 | Seis escritos. Mesmas duas referências só lidas |

### PlayerInfo

Deslocamentos decimais relativos a P, na ordem indicada. As duas rotas de 715 se separam em IL_017C e as de 716 em IL_01ED.

| Campos | Jogador | Híbrido | Tamanho por campo |
|---|---|---|---|
| Fitness, MatchEx, Jadeness | 8, 10, 12 | −284, −282, −280 | 16 bits |
| HomeRep, CurRep, WorldRep | 14, 16, 18 | −278, −276, −274 | 16 bits |
| Ca, Pa | 20, 22 | −272, −270 | 16 bits |
| Peso, Altura | 28, 30 | −264, −262 | 16 bits |
| Value, AskValue | 36, 40 | −256, −252 | 32 bits |
| Morale | 72 | −220 | 8 bits |
| PrefMoves | 208 | −84 | 64 bits |
| DiaMesNasc, AnoNasc | 308, 310 | 72, 74 | 16 bits |
| IntCaps, SubCaps, IntGoals, SubGoals | 327, 328, 329, 330 | 91, 92, 93, 94 | 8 bits |

Há duas diferenças de base no mesmo objeto. Os primeiros grupos até PrefMoves deslocam-se em −292 bytes. Data e estatísticas internacionais deslocam-se em −236. Uma conversão única entre os layouts não preservaria todos os campos.

### Atributos, posições e personalidade

843 e 957 obtêm a mesma base de atributos e posições via 784 para híbridos ou 785 para jogadores. Os objetos são distintos. Personality usa D(P + 204) no híbrido e D(P + 440) no comum. A escrita de cada componente usa o ponteiro armazenado durante sua construção.

| Byte na base de posições | Leitura 844 | Gravação 845 |
|---|---|---|
| +47 | Esquerda, IL_01C2 | Esquerda, IL_01DA |
| +48 | Centro, IL_01F0 | Direita, IL_01F2 |
| +49 | Direita, IL_01D9 | Centro, IL_020A |

Com os bytes 5 e 17 em +48 e +49, a simulação das instruções de carga e gravação sem edição produziu 17 e 5. O desvio ocorre nas quatro parametrizações. É alcançável por 395 e por 749 quando Positions está presente. Essa evidência não se estende automaticamente às posições antigas.

### Contrato, empréstimo e relações

367 lê D(P + 396) e, se não nulo, desreferencia esse resultado. 1181 faz o equivalente em +160. Para empréstimo, 368 lê D(D(P + 396) + 4), sem testar o primeiro resultado antes de somar 4. Exige ponteiro final não nulo e marcador literal 22335388. A constante é a mesma nas quatro rotas. A correspondência em cada versão do jogo ainda exige observação.

LoanContract herda Contract. Em 747/IL_0171 e 749/IL_00BC, callvirt referencia 356 e 357. O objeto criado por 362 usa as sobrescritas 363 e 364. A ausência de uma chamada direta a 364 não torna a gravação de empréstimo inacessível.

Para o cabeçalho H de relações, 1319 recebe D(H + 4) e D(H + 8). Com total a partir de 200, guarda total zero, lista nula e ponteiro −1. Abaixo disso, 1320 aloca a lista e avança oito bytes por registro. Não há limite inferior explícito antes da alocação. 1331 e 1332 leem e escrevem a referência em +0 e bytes em +4, +6 e +7. 749 não chama 1321. A tela usa 1155 → 1152 → chamada virtual de save em cada controle → 557 → 1332.

## 5. Interface e persistência

84/IL_1870 registra 131. Com gameLoaded, o botão percorre panelEditor, chama o método virtual save dos controles compatíveis e atualiza o status para saved. Os [102 vínculos de dados](vinculos.csv) identificam controles, propriedades, tokens e acessores. São 15 em PlayerInfo, oito em Personality, 25 em Positions e 54 em PlayerAttributes. Os campos tratados manualmente ficam fora dessa contagem.

| Tela ou ação | Entrada e saída | Efeito |
|---|---|---|
| Informações pessoais | 422 → 423 | País selecionado, ano e dia do ano menos um, valores por TryParse e conversão de euro ou dólar para libra. Chama 749 em IL_0156 |
| Suspensão e lesão | 424 e 425 | Atribuem o estado das caixas aos setters unidirecionais. Marcar não cria suspensão ou lesão |
| Movimentos preferidos | 19 → 20 | Atualiza PrefMoves e chama 749 |
| Posições e atributos | 394 → 395 e 1133 → 1134 | Constroem componentes próprios e chamam 845 ou 959 |
| Contratos | 279 → 281 | Retém as referências de contrato e empréstimo e salva por chamada virtual |
| Relações | 1154 → 1155 | Salva registros individualmente |
| Clonagem | 1083, 1084 → 1085 | Resolve cada destino, aplica seleção de grupos e chama 749 em IL_0304 |
| Elenco | 1078 → 1141, 1144–1146 | Carrega, exibe e aplica operações coletivas |

422 captura e descarta a exceção na região IL_0051–IL_079B. Uma tela parcialmente preenchida pode não exibir diagnóstico. Os RIDs 1123 e 1125–1130 chamam 1124 com pares CA/PA de 200/200, 160/190, 140/170, 120/150, 100/130, 50/100 e 1/50. O método modifica Information de um Player temporário e retorna sem chamar 716 ou 749. No caminho de comissão usa 744 sobre o ponteiro obtido de Coach. 1134 salva apenas Attributes. Não há evidência de persistência de CA/PA por essa sequência.

**Ordem de savePlayer.** 749 relê B, valida D(B + 24) para suspensão e D(B + 12) para lesão, gravando respectivamente em B + 32 e B + 20. Depois testa individualmente Personality, Information, Positions, Attributes, Loan e Contract, nessa ordem. Finaliza com os quatro ponteiros de identidade. Não verifica quais campos foram editados. Não existe rollback em 749. Os 155 locais de chamada de gravação no recorte descartam o retorno Int32 com pop. O total inclui ramos mutuamente exclusivos e não mede operações por clique. O texto saved não confirma persistência.

### Clonagem e operações coletivas

O [switch de 15 grupos](clonagem.csv) de 1085/IL_0127 identifica cada atribuição. O método cria duas instâncias do destino, reutiliza a segunda como referência de comparação e atribui currentP ao local 3. Em seguida redireciona o ponteiro desse objeto e os de componentes ao destino. Não se observa cópia profunda da origem. Os casos marcados transferem valores do local 2 para o local 3, preservando no objeto de trabalho os grupos correspondentes do destino. O significado visual da marcação requer conferência da tela. Relations é substituído, mas não é salvo por 749. Contract e Loan da origem não recebem o mesmo redirecionamento explícito. Há risco de reutilizar estado entre destinos. Os dois finally descartam enumeradores e o catch exibe erro, sem restauração transacional.

1141 percorre a extensão completa e ignora elementos nulos. 1144, 1145 e 1146 usam comprimento menos um e não repetem a guarda individual. Os dois primeiros removem lesão e suspensão. O terceiro ajusta Happiness a 100, Unhappy a zero, Fitness e MatchEx a 10000 e Morale a 100. Acesso a contrato ausente ou posição vazia pode interromper a operação. Os três chamam 749 por elemento processado. Um elenco unitário não entra nesses laços.

## 6. Quatro builds

Dos [172 campos de perfil lidos](perfis.csv), oito variam. Os outros 164 têm o mesmo valor nas quatro colunas. A tabela separa os deslocamentos relativos dos marcadores de identificação. Ver também os [seletores de listas](../memoria/seletores.csv) e a [pesquisa](../pesquisa/README.md).

| Campo | 8.0 · 44497 | 8.0.1 · 48774 | 8.0.2 · 52395 | 8.0.2 · 52512 |
|---|---:|---:|---:|---:|
| AttributesAndPositions | 200 | 204 | 204 | 204 |
| StaffPlayerAttributesAndPositions | −92 | −88 | −88 | −88 |
| PlayerBan | 22720460 | 22881020 | 22976660 | 22976660 |
| PlayerInjury | 22720400 | 22880960 | 22976600 | 22976600 |
| Player | 22427308 | 22585628 | 22721556 | 22721556 |
| Staff | 22501220 | 22661292 | 22742756 | 22742772 |
| PlayerStaff | 22721572 | 22882132 | 22977756 | 22977772 |
| Gamer | 22491308 | 22651372 | 22732836 | 22732852 |

As duas 8.0.2 diferem aqui nos três marcadores de Persons. OffsetNation, que também muda na pesquisa, não é lido neste recorte. O reconhecimento do híbrido depende do perfil correto antes da construção de Player.

## 7. Verificação e limites

Na raiz do repositório, executar com Python 3 sem otimização.

```sh
python tools/verificar_player.py
python tools/player.py --original /caminho/FMRTE.exe /caminho/FM2008.mapping
```

O [verificador](../tools/verificar_player.py) regenera as tabelas em diretório temporário e compara os bytes. Interpreta um subconjunto fechado de opcodes com endereços fictícios. Os 64 casos combinam quatro perfis, quatro chamadas de construtor, dois estados de marcadores e dois retornos simulados de contrato. Os 20 percursos adicionais cobrem posições, atributos, personalidade e os dois layouts de PlayerInfo. As leituras simuladas usam valores identificáveis por endereço, sem reproduzir toda a representação binária do Windows. Componentes, textos e contratos são substituídos no teste do objeto principal. O [extrator](../tools/player.py) com --original confere a imagem por SHA-256 e compara individualmente deslocamento IL, opcode e operando. Sem argumentos usa os dados versionados.

**Pendências para a modernização.** Confirmar em cópias de partidas a identidade híbrida, o marcador de empréstimo, a persistência de CA/PA, a seleção de grupos com dois destinos, elementos nulos e a última posição do elenco. Comparar antes, depois e após recarga nas quatro builds. Nenhum processo foi aberto, nenhuma partida foi modificada e nenhum desvio original foi corrigido nesta fase.
