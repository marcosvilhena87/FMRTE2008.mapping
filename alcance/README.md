# Fase 11.4 — Grafo global e alcançabilidade desde Program.Main

**1.196 das 1.421 definições têm caminho possível no modelo.** Entre as 225 restantes, 179 não recebem aresta de entrada e 41 dependem de outras rotinas sem caminho desde Main. A classificação separa ainda três autorreferências, um método-base substituído e um setter condicional. Nenhuma rotina foi removida.

Fonte — [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. A contribuição do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) continua limitada ao leitor e dependências. O grafo descreve esta imagem do editor. Não há execução de partidas ou modificação do programa.

## Consulta e reprodução

* [Matriz dos 1.421 métodos](metodos.csv) — cada linha contém RID, token, classe de corpo, instruções, classificação, indicador de retorno vazio, origens, destinos, ciclo, predecessor, posição IL, mecanismo, requisitos e um caminho de referência.
* [Grafo DOT](global.dot) — 1.421 nós e 2.811 ligações agrupadas por origem, destino e habilitação. Verde indica origem explícita, azul ativação, lilás integração, amarelo reflexão e cinza ausência de caminho. Arestas tracejadas estão desabilitadas no modelo. Um rótulo com + exige os RIDs indicados.
* [6.224 relações](arestas.csv) — conserva os locais individuais e alternativas para um mesmo local. 5.783 estão habilitadas. A IL de uma relação inferida identifica o ponto que dá suporte à hipótese, como a criação de um controle ou a inscrição em um evento. O [índice de requisitos](predicados.csv) detalha as 87 relações condicionadas por outros métodos.
* [Tipos](tipos.csv), [ciclos](ciclos.csv), [sem caminho](sem_caminho.csv) e [corpos vazios](vazios.csv) permitem consultas por categoria. Os 16.929 locais externos em [1](externos_1.csv), [2](externos_2.csv) e [3](externos_3.csv) usam os nomes e assinaturas do [catálogo](../cil/tokens.csv). As duas construções genéricas internas via MemberRef foram resolvidas no próprio grafo.

O caminho de cada linha usa a primeira camada em que o método aparece. É uma cadeia de evidências, sem compromisso de ordem temporal entre eventos. Para reproduzi-la, consulte também os requisitos de cada aresta. Por exemplo, 132 pode registrar 137, mas o grafo só habilita essa relação se o Invoke 620 também tiver caminho. Os campos origens, destinos e ciclo incluem o grafo potencial completo. A habilitação informa o que sobrevive ao filtro a partir de 499.

## Modelo e limites

A única raiz é Program.Main, RID 499, token 0x060001F3. O leitor conferiu o ponto de entrada e o atributo STA. A cada rodada acrescentam-se os destinos cuja origem e todos os requisitos já estão no conjunto. O cálculo para quando não há acréscimos. Uma segunda implementação com fila e pré-requisitos pendentes reproduz os quatro conjuntos. Não se atribui uma raiz a todo método público.

| Camada cumulativa | Novos | Total | Evidência admitida |
|---|---:|---:|---|
| 0 explícito | 18 | 18 | Main, chamadas fixas, construções e MemberRef interno |
| 1 ativação | 806 | 824 | Eventos, workers, threads, delegados, inicialização estática e despacho virtual |
| 2 integração | 371 | 1.195 | Vinculações, ordenação, descarte e candidato de despacho pelo CLR |
| 3 reflexão | 1 | 1.196 | Propriedades XML do domínio identificado |
| 4 sem caminho | 225 | — | Não admitidos pelas regras anteriores |

| Corpo | Com caminho | Sem caminho | Total |
|---|---:|---:|---:|
| CIL | 1.179 | 196 | 1.375 |
| runtime | 12 | 28 | 40 |
| PInvoke | 5 | 1 | 6 |
| Instruções contidas nos corpos CIL | 71.993 | 4.527 | 76.520 |

O resultado complementa a [Fase 11.3](../cobertura_cil/README.md), que usava cada entrada de método como raiz local. Aqui 196 corpos não foram ligados à entrada da aplicação. Os números de instruções somam os corpos inteiros. Não medem instruções executadas ou ramos viáveis.

O modelo admite interações possíveis em controles construídos, sem provar visibilidade, dados disponíveis, ordem dos cliques ou identidade da sessão. As dependências entre métodos são verificadas como conjuntos, sem exigir a mesma instância. A análise pode incluir trajetórias incompatíveis entre si e omitir entradas arbitrárias via reflexão, bibliotecas, XML alterado ou outro processo. O DOT sozinho não aplica as condições adicionais. A matriz e o auditor são a referência.

## Caminho de carregamento

```mermaid
flowchart TD
    A["499 Main"] --> B["85 e 84 frmMain"]
    B --> C["86 Load"]
    B --> D["132 Clique em Carregar"]
    C --> E["113 e 115 Preferências"]
    D --> F["585 loadFMProcess"]
    F --> G["587 Jogadores"]
    F --> H["586, 590 e 591"]
    H --> I["1341 Início Int32"]
    I --> J["1345 Worker"]
    J --> K["1354 Invoke"]
    K --> L["609, 607 e 608"]
    G --> M["611 Zonas"]
    L --> M
    M --> N["616 e 620 Invoke"]
    N --> O["133 e 137 Interface"]
```

O diagrama resume a sequência funcional. As inscrições dos RIDs 586, 590 e 591 são requisitos da entrega aos respectivos callbacks. O RID 84 carrega o endereço de 132 em IL_199C e registra Click em IL_19A7. O antigo 87 também contém chamada a 585, mas não tem entrada identificada. A presença do corpo de 87 não fornece uma segunda rota ativa.

**Eventos.** Das [738 construções de delegados](ativacoes.csv), 731 representam inscrições, seis criam Thread e uma passa um delegado local a Control.Invoke. Os 706 locais classificados como WinForms, seis de BackgroundWorker e três de 132 recompõem as 715 inscrições da interface. Outros quinze são dos cinco iniciadores de varredura e um do temporizador. Em 132, as inscrições de conclusão em IL_0039 e IL_0067 permanecem distintas. Os dois caminhos exigem 620. O grafo não calcula multiplicidade de disparos.

**Pesquisa.** O RID 95 registra três pares de DoWork e RunWorkerCompleted e possui três chamadas RunWorkerAsync. Os pares são 101/98, 102/99 e 103/96. O vínculo de 136 com ele mesmo registra o reenvio por Control.Invoke, condicionado em execução a InvokeRequired. A entrada runtime Progress.Invoke, RID 180, foi incluída como candidata de integração com o CLR, com o construtor 179 como requisito. Não há chamada CIL direta a 180. A invocação real pode ir direto ao delegado.

**Inicializadores.** Os [13 construtores estáticos](inicializadores.csv) pertencem a tipos beforefieldinit. Há 1.997 relações por leitura ou escrita de campo estático fora do próprio inicializador. Doze têm origem alcançável. Settings, RID 1165, depende de um acesso em 1163 sem caminho. A política não fixa o instante de execução do CLR.

## Despacho virtual, interface e reflexão

Os [40 pontos de despacho virtual](virtuais.csv) produzem 52 alternativas após o refinamento pelo receptor. Os 14 locais de load foram ligados às páginas concretas dos auxiliares 117–130. O corpo-base 4 continua declarado em 14 operandos, porém as instâncias construídas substituem esse método. Em contraste, 131/IL_003A pode chegar ao save vazio 5 em páginas de elenco e clonagem. 1152/IL_0032 despacha o controle filho relation para 557.

As referências a Contract foram separadas pela origem do receptor. 747/IL_0171 recebe Loan e alcança 363 após a construção em 747/IL_00E9, RID 362. 281/IL_03F3 e 749/IL_00BC alcançam 364. O construtor alternativo 361 não tem caminho. Exigi-lo para ativar todos os métodos de empréstimo excluiria indevidamente o caminho do construtor vazio.

Os [217 vínculos](vinculos.csv) incluem 194 chamadas de associação por propriedade, 19 colunas e quatro nomes de propriedades das listas de situação contratual. A resolução usa o tipo da fonte e o nome do membro. Foram admitidos 194 getters e 190 setters nas associações, como possibilidades. Na grade Standing, sete colunas visíveis editáveis habilitam setters. Os dez campos de colunas ocultas conservam as associações de leitura. TeamPtr não ganhou setter pela coluna oculta. Val e Key de Common.ValuePair são lidos pelo controle. As duas chamadas Sort em 240 e 399 sustentam Compare 1102 via IComparer e a construção 1103. O comparador por valor permanece sem construção localizada.

Para descarte, a criação de um controle visual admite a possível execução de seu Dispose gerenciado. Isso não garante liberação de recursos em todo fechamento. Player.Dispose 743 fica fora. Sua referência em 421 depende do unLoad de personInformation, sem entrada. Não se presumiu descarte automático de todo objeto que implementa IDisposable.

O [inventário de reflexão](reflexao.csv) registra 271 referências a System.Type, System.Reflection e Activator. O RID 473 admite criação por nome. 477–480 procuram métodos de coleção por InvokeMember. Os três XML fornecidos não identificam tipos das famílias residuais. Os caminhos normais de Config e Language delimitam as propriedades admitidas. O único acréscimo líquido nessa camada foi Language.set_Name, RID 632, a partir de 636, 448 e 476. Language.Strings já nasce como SortedList em 630. O caminho normal de 448/IL_0142 preenche a coleção existente por 449. Conservou-se 634 como candidato condicional fora do conjunto principal.

## Componentes residuais

| Situação | Métodos | Exemplo |
|---|---:|---|
| Sem aresta de entrada no modelo | 179 | 87, 1104, 1105, 1367, 1388 |
| Cadeia sem raiz | 41 | 421 → 743 e 1388 → 1394 com requisito 1392 |
| Apenas autorreferência | 3 | 190, 252 e 411, rotinas colorizeAllTexts |
| Slot substituído | 1 | 4, commonUserControl.load |
| Reflexão condicional excluída | 1 | 634, Language.set_Strings |

Onze tipos com métodos ficaram integralmente sem caminho. Fora das duas famílias de memória estão Resources, frmLoading, frmLoadingDel, SortByValueComparer e Settings. Os [13 componentes cíclicos](ciclos.csv) incluem 11 autorreferências isoladas e dois grupos de leitura e escrita XML, com cinco e seis métodos. Os ciclos foram calculados no grafo potencial, sem assumir repetição infinita.

Dos 28 corpos formados apenas por ret após excluir nop, 20 têm caminho. Os oito restantes são 4, 6, 79, 88, 139, 612, 1139 e 1151. O Load 79 está inscrito no desenho de frmLoading, mas o formulário não ganhou raiz. O retorno vazio de um handler inscrito é diferente de uma rotina sem entrada.

### IrregularMemoryScan e MemoryFreeze

A [trilha de 645 instruções](familias.csv) cobre as duas famílias, incluindo os tipos auxiliares que têm corpo. A verificação cruzou os 1.421 métodos, o grafo de tipos, referências resolvidas, literais, callbacks e arquivos XML originais. Não há aresta de fora para os 37 métodos dessas famílias nem entrada identificada por configuração. Esses componentes usam serviços comuns do editor. O uso compartilhado de ProcessMemoryReader não constitui chamada na direção inversa.

| Família | RIDs | Definições | Instruções | Caminhos desde 499 |
|---|---|---:|---:|---:|
| IrregularMemoryScan e delegados | 1361–1386 | 26 | 420 | 0 |
| MemoryFreeze e MemoryRecords | 1387–1397 | 11 | 225 | 0 |

**IrregularMemoryScan.** Os RIDs 1361–1366 são acessores de eventos. 1367 recebe processo e endereços. As raízes hipotéticas 1368, 1369 e 1370 chegam respectivamente a 1372, 1373 e 1374 no modelo por Thread.Start. O RID 1371 emite cancelamento e tenta encerrar a thread. Os workers publicam progresso, reavaliam os endereços e emitem conclusão. As contagens positivas são testadas antes da conversão, sem exigir a largura inteira. Existem 13 locais Invoke sem alvo interno inscrito, incluindo cancelamentos. Não se comprovou execução desses caminhos. Na família RegularMemoryScan, apenas a rota Int32 1341 → 1345 foi ligada a Main. Os métodos alternativos 1346 e 1348 não possuem chamadores identificados.

**MemoryFreeze.** O construtor 1388 cria o temporizador, o leitor e a coleção e registra 1394 em IL_0045. O getter 1387 copia os registros. As sobrecargas 1389–1391 aceitam três larguras. 1392 configura o intervalo e inicia o temporizador. 1393 o interrompe. O handler 1394 possui três chamadas a 1413, em IL_005F, IL_00B1 e IL_0103. O caminho local é independente dos 262 locais de salvamento da [Fase 11.3](../cobertura_cil/README.md). Nenhuma rota de tela ou inicialização para o construtor e os comandos foi localizada. No modelo, nem o construtor isolado nem StartFreezing isolado habilitam o callback.

## Validação

Na raiz do projeto, use Python sem otimização. A execução com imagem acrescenta os diretórios que contêm FMRTE.exe, config.xml e Languages no primeiro argumento e o leitor no segundo. Use --gerar somente para reconstruir as projeções.

```sh
python tools/auditar_alcance.py
python tools/auditar_alcance.py DIRETORIO_DO_FMRTE DIRETORIO_DO_LEITOR
python tools/auditar_pilha.py
python tools/auditar_estrutura.py
python tools/auditar_interface.py
python tools/verificar_memoria.py
```

O [auditor](../tools/auditar_alcance.py) verifica os caminhos, os requisitos e a reprodução byte a byte dos arquivos. As raízes hipotéticas são testes de isolamento e não entram na contagem oficial. O DOT foi processado pelo Graphviz. As classificações são estáticas e ficam disponíveis para futura modernização.
