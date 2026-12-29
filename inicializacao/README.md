# Fase 01 — Inicialização e carregamento do FMRTE 2008

O botão Carregar usa o RID 132. O retorno 1 indica que o caminho de inicialização chegou ao fim do método 585. A conclusão da sessão depende de quatro incrementos no RID 611. Mesmo assim, uma lista vazia de candidatos pode contar como etapa concluída. São três pontos distintos para quem quiser reproduzir a interface original.

**Referência.** [FMRTE2008, revisão cac57ca](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 do executável `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Todos os RIDs abaixo são decimais. Os offsets IL são hexadecimais e locais ao método. As observações são estáticas. Os riscos de concorrência indicam possibilidades, sem estimativa de frequência.

## Rastreabilidade

| Registro | Uso |
|---|---|
| [Métodos](metodos.csv) | 230 registros, com 198 corpos, 28 métodos de runtime e 4 importações nativas. Inclui o caminho principal, dependências transitivas diretas, callbacks, inicializadores, rotas comparativas e pontos de contato com outros subsistemas |
| [Instruções](instrucoes.csv) | 12.354 linhas. Filtre por RID e IL. A coluna bloco leva à origem da sequência, protegido_por às cláusulas e sucessores às saídas da última instrução de cada bloco |
| [Componentes](componentes.csv) | 37 campos atribuídos no RID 84 e a instrução imediatamente anterior |
| [Eventos](eventos.csv) | 77 locais de inscrição reconhecidos pela sequência ldftn, newobj e add_*. Não são contagens de execuções ou de eventos distintos |
| [Perfis](perfis.csv) | 20 ramos de seleção de rotinas, cinco seletores por perfil |
| [Idiomas](idiomas.csv) | Chaves literais, consulta dinâmica e disponibilidade nos dois XMLs |
| [Exceções](excecoes.csv) | 21 cláusulas com limites exclusivos à direita. A chave é o par método e ordem |

O escopo inclui métodos auxiliares para comparação. Estar na tabela não significa que o método é executado em toda abertura. A [matriz global](../cil/matriz.csv) permite investigar os manipuladores de edição, busca e opções além dos pontos de contato documentados aqui.

## 1. Entrada e construção da janela

O cabeçalho CLI aponta para 0x060001F3, RID 499. A linha 26 de CustomAttribute associa STAThreadAttribute a Main. As seis instruções habilitam estilos visuais, passam false a SetCompatibleTextRenderingDefault, constroem frmMain (IL_000B), entram no laço de Application.Run (IL_0010) e retornam após o término.

O construtor 85 chama Form::.ctor e InitializeComponent (84, IL_0007). O RID 84 contém 2.321 instruções em um bloco normal. Cria o contêiner e o gerenciador de recursos, instancia os controles, configura layout e imagens e registra 51 inscrições em 41 manipuladores. O painel panelEditType começa desabilitado (IL_07C3). O ícone da bandeja é associado ao contêiner (IL_00A7–00B1) e fica visível (IL_0A26). A barra recebe passo 1 e valor 50 no desenho inicial. O formulário registra Load em IL_1F8D e encerra a montagem em IL_2057.

O RID 86, Form1_Load, desativa a verificação de acessos ilegais entre threads em IL_0001. Em seguida chama 113, 115 e 164 para configuração, idioma e imagens. Restaura o cabeçalho, limpa os rótulos de clube e nação, centraliza a barra de ferramentas, aplica lblStatus, oculta o progresso e configura dicas. Não há chamada a loadFMProcess nessa sequência. O formulário auxiliar frmLoading tem construtor 78 sem chamador direto catalogado. Seu Load (79) apenas retorna. A interface ativa usa a barra de frmMain.

## 2. Configuração, idiomas e recursos

| Origem | Idioma | Moeda | Depuração | Multiplicador |
|---|---|---|---|---|
| Construtor Config, RID 641 | String vazia | Euro, valor 0 | false | 5 |
| [config.xml distribuído](https://github.com/marcosvilhena87/FMRTE2008/blob/cac57cad924126c40d4a7afdcc79fb1e4ffe22de/config.xml) | english.xml | Pound, valor 1 | false | 5 |

- AppConfig::.cctor (640) cria Config e define config.xml. O RID 638 procura o arquivo no diretório corrente. Se existir, substitui o objeto antes de chamar Config.ReadXml (651), que delega ao CustomXmlSerializer (435). O RID 113 descarta o resultado booleano. Arquivo ausente deixa a configuração existente. Uma exceção pode deixar um objeto parcialmente preenchido. A mensagem de erro de configuração menciona arquivo de idioma no próprio original.
- O RID 115 obtém LangFile e chama changeLang (625), que delega a loadFile (623). O diretório é Languages sob o diretório corrente. Language.ReadXml (636) usa o mesmo serializador. Em caso de sucesso, o RID 114 percorre a hierarquia de controles, busca por Name em Label, Button e TabPage e só altera textos com tradução não vazia. O RID 115 ajusta ainda os botões de opções e pessoa atual e limpa o texto do botão de limpar.
- Se o idioma não existe, 623 devolve false. getString (627) cria Language com SortedList vazia quando necessário e devolve string vazia para chave ausente. Não foi encontrado carregamento automático de english.xml como alternativa. Os XMLs contêm 546 chaves em inglês e 544 em português, 540 comuns e 550 na união, incluindo uma chave vazia em português. Todas as 20 consultas literais deste recorte encontram chave nos dois arquivos. A consulta por Control.Name é dinâmica.
- O RID 164 usa images/toolbar/OptionsButton.png e currentPerson-Normal.png. As duas imagens foram conferidas no repositório de origem. O método usa Image.FromFile sem captura local. Um diretório corrente diferente pode alterar a localização dos recursos.
- No retorno às opções, 168 abre o diálogo. O RID 68 atualiza preferências e chama 639. Ao receber OK, 168 descarta os controles do painel de edição, limpa a coleção e reaplica o idioma. O cancelamento não percorre esse caminho.

## 3. RID 87 e RID 132

| Evidência | [87 — button1_Click](../cil/fluxo87.svg) | [132 — btnLoad_Click](../cil/fluxo132.svg) |
|---|---|---|
| Token | 0x06000057 | 0x06000084 |
| Vínculo com btnLoad | Nenhum encontrado | 84 carrega btnLoad em IL_1996, usa ldftn em IL_199C, cria EventHandler em IL_19A2 e chama add_Click em IL_19A7 |
| Chamada do RID 585 | IL_0022 | IL_0051 |
| Sucesso | Acrescenta versão ao título | Atualiza lblGameVersion e repete a inscrição de conclusão |
| Falhas examinadas | −2 e −1 | −2, −1 e −3 |
| Preparação | Cronômetro quando Debug | Zera gameLoaded, inicializa barra, aciona cronômetro quando Debug e assina progresso e conclusão |

Esses são os dois únicos chamadores diretos de loadFMProcess. Não há chamada ou ldftn para 87 nas 76.520 instruções. A ligação do botão a 132 é positiva e verificável. A análise não descarta invocação externa ou por reflexão de 87. Ambos usam a chave 0001 duas vezes na mensagem de versão não reconhecida, embora 0002 exista. O RID 132 usa texto inglês fixo para −3.

## 4. Identificação do processo e da versão

O RID 585 inicializa a saída de versão com texto vazio e loadComplete com false. listProcesses (584) enumera Process.GetProcesses, cria IDsList com o comprimento de **todos** os processos e preenche a partir do início apenas os PIDs cujo MainWindowTitle começa com Football Manager 2008. Não reduz o vetor ao número de correspondências. O RID 585 testa o comprimento em IL_0017–001A, inicializa contadores e escolhe o índice zero em IL_0024–002B. Não há seleção por caminho, hash ou confirmação entre múltiplos candidatos.

| Retorno | Condição observada no RID 585 | Efeito no RID 132 |
|---|---|---|
| 1 | IL_00A6 após as chamadas de inicialização | Atualiza a versão. A sessão ainda depende do progresso |
| −1 | IL_00AF se o comprimento do vetor for zero | Mensagem 0005 com título 0006 e ocultação da barra |
| −2 | IL_00AA se SetGameVersion retornar false | Mensagem com a versão e ocultação da barra. O RID 960 não apresenta saída normal false nesta imagem |
| −3 | IL_00B3–00B9 captura System.Object e descarta o objeto | Erro genérico e ocultação da barra |

**Correção da leitura preliminar.** A mensagem de −1 diz que o jogo não está em execução. Havendo outros processos e nenhum título compatível, o vetor ainda tem comprimento positivo e o primeiro valor é zero. A tentativa de consultar o PID 0 pode resultar em −3. A versão desconhecida também não implica automaticamente −2.

A versão exibida vem de ProductVersion, troca cada f por ( e acrescenta ). A decisão usa FileVersion e FilePrivatePart convertido em texto. O RID 960 compara as strings exatas abaixo.

| FileVersion | Parte privada | Perfil original | Valor |
|---|---|---|---:|
| 8.0 | 44497 | v8_0_0 | 0 |
| 8.0.1 | 48774 | v8_0_1 | 1 |
| 8.0.2 | 52395 | v8_0_2v1 | 2 |
| 8.0.2 | 52512 | v8_0_2v2 | 3 |

Com parte privada desconhecida, 8.0 mantém o perfil 0, 8.0.1 mantém 1 e 8.0.2 usa 3. Demais versões, inclusive a string literal 8.0.0, caem no perfil 3. Todos esses caminhos exibem aviso e retornam true. A aceitação pelo editor não comprova compatibilidade com a estrutura do jogo.

## 5. Entidades e ordem de lançamento

```mermaid
flowchart TD
    A["585 · Versão selecionada"] --> B["366 · Contratos"]
    B --> C["590 · Dispara equipes"]
    C --> D["591 · Dispara ligas"]
    D --> E["587 · Lê jogadores e incrementa"]
    E --> F["586 · Dispara pessoas"]
    F --> G["585 · Retorna 1"]
    C -.-> H["607 · Equipes"]
    D -.-> I["608 · Ligas"]
    F -.-> J["609 · Pessoas"]
    H --> K["611 · Contador"]
    I --> K
    J --> K
    E --> K
    K -->|"igual a 4"| L["137 · Habilita edição"]
```

As setas pontilhadas indicam callbacks. A sequência 590, 591, 587, 586 é a ordem das chamadas em IL_0092–00A1. A ordem dos finais das threads pode variar.

| Entidade | Seleção e inicialização | Evidência |
|---|---|---|
| Contratos | 366 → 365 | Os quatro ramos chamam a mesma rotina de offsets. Não soma zona |
| Equipes | 590 → 996 → 607 → 995 | Rotinas próprias por perfil. Todas carregam também offsets de Club e Nation por 967 e 504 |
| Ligas | 591 → 293 → 608 → 292 | Os quatro perfis usam a rotina 291. As constantes de seleção variam |
| Jogadores | 587 → 758 → 757 | Leitura síncrona. Os perfis 2 e 3 compartilham 754. Uma leitura adicional tem o resultado descartado antes de 611 |
| Pessoas | 586 → 1175 → 609 → 1174 | Quatro rotinas de perfil. O RID 1176 refaz o índice da comissão, incluindo staff, jogador-técnico e treinador humano |

Os RIDs 588 e 589 oferecem buscas independentes de nações e clubes. Não têm chamador direto nem ldftn na imagem. Carregar os offsets dessas entidades por Teams não executa os inicializadores separados de lista 506 e 968. As listas e contadores estáticos de entidades recebem os valores iniciais nos respectivos construtores estáticos. initVars (583) não reinicializa todas essas estruturas em uma nova tentativa.

## 6. Threads, delegados e progresso

Cada iniciador assíncrono cria uma instância de RegularMemoryScan e registra três delegados. O progresso local aponta para 593 e o cancelamento para 592. Ambos contêm apenas ret. A conclusão usa 607, 608 ou 609. O catch de System.Exception cobre somente IL_0063–0077 dos iniciadores. Exibe uma mensagem e retorna sem propagar a falha. Uma falha nessa região pode deixar o RID 585 retornar 1 sem que todas as zonas avancem.

O RID 1341 verifica uma thread anterior da mesma instância, emite cancelamento e chama Abort se ela continuar ativa. Em seguida cria ParameterizedThreadStart para 1345 e chama Thread.Start em IL_0056. Cada iniciador cria sua própria instância. Não foi identificado Join ou cancelamento global de uma carga anterior. O RID 1343, CancelScan, não tem chamador direto identificado.

O RID 1345 abre o leitor, adquire ProcessMemoryReader.mutex e reutiliza ou calcula a coleção de regiões. Libera o mutex em IL_00A1, percorre a coleção e fecha o identificador em IL_01BE no fluxo normal. O finally cobre a enumeração e descarta o enumerador. Não garante a liberação do mutex ou o fechamento do identificador em todos os erros. O retorno booleano da leitura nativa é descartado no RID 1411. O RID 1410 captura erros de fechamento e mostra mensagem. Ao final normal, 1345 emite progresso local 100 e depois conclusão com o vetor de resultados. Uma exceção da thread não é capturada pelo try do chamador 585 em outra thread.

Os três callbacks percorrem candidatos, verificam o marcador e chamam o inicializador correspondente quando há correspondência. Não interrompem a busca na primeira. O incremento em IL_0040 fica depois do laço e também ocorre com vetor vazio. Sem validação adicional das listas, o contador pode atingir quatro com dados ausentes ou anteriores.

| Ordem no RID 611 | Ação |
|---|---|
| IL_0000–000C | Emite ScanProgressChanged com valor 1. O RID 133 executa PerformStep |
| IL_0011–003E | Aguarda ScanFunctions.mut, dorme 300 ms com o mutex adquirido, incrementa o byte loadedZones, copia o valor e libera o mutex |
| IL_0043–0049 | Compara a cópia com totalZones por igualdade exata |
| IL_004B–006B | Define loadComplete, limpa a coleção de regiões, zera rangeReaded e invoca ScanProgressCompleted |
| IL_006C–0072 | Define loadComplete como false nos demais valores |

O RID 137 atualiza dataLoaded, mostra um balão na bandeja, habilita panelEditType, grava gameLoaded como true e oculta a barra. O manipulador homônimo 612 de ScanFunctions apenas retorna. Não há teste de delegado nulo antes das duas invocações de 611.

## 7. Sessão, repetição e encerramento

- **Barra.** O RID 134 mostra Loading..., lê totalZones em IL_0032 e zera o valor da barra. Isso precede o RID 583, único inicializador explícito do total para quatro. Na primeira tentativa, o campo ainda pode estar em zero. O RID 136 usa InvokeRequired e Control.Invoke para ocultar a barra em falhas. Os manipuladores 133 e 137 atualizam a interface diretamente. Desabilitar a verificação entre threads não sincroniza essas atualizações.
- **Inscrições.** O RID 132 registra conclusão em IL_0039 e progresso em IL_004A. Após retorno 1, registra novamente a mesma conclusão em IL_0067. Os RIDs 579 e 581 usam Delegate.Combine. Os removedores 580 e 582 não têm chamador direto. Após dois sucessos, o modelo sequencial acumula dois registros de progresso e quatro de conclusão. A quantidade de notificações efetivamente exibidas depende da ordem de execução.
- **Isolamento.** A comparação do contador ocorre depois de liberar o mutex. Não há identificador de geração nas notificações. Se duas tentativas se sobrepuserem, um callback anterior pode contribuir para o novo total. Um quinto incremento pode voltar a definir loadComplete como false sem limpar gameLoaded. É um risco deduzido do código.
- **Permissões funcionais.** As buscas 89 e 484 consultam loadComplete. Salvar (131) e pessoa atual (169) consultam gameLoaded. O clique 132 limpa gameLoaded, mas não desabilita novamente panelEditType. O caminho de erro oculta a barra sem restaurar explicitamente o texto anterior. Um status visual isolado não determina a disponibilidade de todos os comandos.
- **Janela.** Minimizar (147) atribui WindowState 1. O duplo clique da bandeja (165) chama Activate e BringToFront sem atribuição explícita a WindowState. Fechar (142) chama Form.Close. Dispose (83) descarta o contêiner quando aplicável e delega à base. O RID 84 não registra FormClosing para aguardar trabalhadores ou remover os eventos estáticos. Não se confirmou o comportamento temporal do encerramento em Windows.

## 8. Reprodução e limites

O código da fase lê as listagens existentes. Para reconferir o executável, usa somente o leitor CIL e leitores auxiliares da [revisão 30cfda5 de FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f). Nenhuma implementação reconstruída é tratada como comportamento original.

Na raiz do repositório, com Python 3.10 ou posterior, execute sem otimização. A verificação de cenários independe dos outros repositórios. Os dois comandos seguintes são opcionais e usam cópias das revisões indicadas, com os bytes originais dos XMLs preservados.

```sh
python tools/cenarios_iniciais.py
python tools/inicializacao.py --original ../FMRTE2008/FMRTE.exe ../FM2008.mapping
python tools/recursos_iniciais.py ../FMRTE2008
```

O primeiro teste interpreta as instruções do seletor 960 com mensagens simuladas para 16 entradas, verifica inscrições e modela quatro sequências de tentativas e 24 combinações de ordem e resultados de zonas. Também regenera seis CSVs em diretório temporário e compara os bytes. O segundo comando verifica o ponto de entrada, STA e cada opcode, offset e operando selecionado contra o binário. O terceiro valida os arquivos de configuração, idiomas e imagens e gera idiomas.csv. Os testes não executam o FMRTE, não abrem processo do jogo e não homologam builds em partidas reais.
