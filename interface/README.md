# Fase 10 — Interface gráfica, navegação e ciclo de vida

A fonte primária é o [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. A única contribuição externa do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foi o leitor CIL com suas dependências. As regras abaixo foram obtidas das instruções e metadados do editor. Não houve alteração do programa nem leitura de uma partida.

O editor mantém uma janela principal e troca o conteúdo do painel central. A árvore define a página ativa. A lista de histórico guarda referências às entidades. Essa separação explica por que clicar em Anterior não recupera necessariamente a última pessoa consultada e por que voltar a uma página pode reconstruí-la sem salvar a edição anterior.

![Geometria inicial de frmMain e destinos dos cliques](janela.svg)

## Como conferir o mapa

RID é a linha de MethodDef. A notação 84/IL_199C aponta para uma instrução dentro do método 84. [Métodos](metodos.csv) localiza as listagens completas. [Ciclo](ciclo.csv) reúne 1.938 instruções selecionadas para consulta rápida. [Chamadas](chamadas.csv) registra referências diretas. Inscrições, despacho virtual e chamadas do Windows exigem consultar também eventos e páginas.

| Escopo | Cobertura estática |
|---|---|
| [Componentes](componentes.csv) e [campos](campos.csv) | 21 tipos com InitializeComponent, 741 campos, 446 métodos e 55.302 instruções |
| Com métodos auxiliares | 472 métodos, 55.688 instruções, oito métodos de delegados sem corpo CIL |
| [Controles](controles.csv) | 21 raízes e 674 campos inicializados, dos quais 634 em Controls, 29 colunas, dois itens e nove componentes auxiliares |
| [Eventos](eventos.csv) e [destinos](handlers.csv) | 706 inscrições no desenho e nove durante a execução, 192 métodos de destino |
| [Ações](acoes.csv), [recursos](recursos.csv) e [exceções](excecoes.csv) | Operações de interface, referências a arquivos e recursos e regiões protegidas |

As contagens medem locais no código. Uma inscrição pode ocorrer várias vezes. Em controles, IL_criacao marca a atribuição ao campo. Células vazias não asseguram valor falso. As coordenadas precedem escala, layout e alterações em execução. Os auxiliares incluem quatro contêineres, dois BindingSource, NotifyIcon, ImageList e ToolTip.

## Abertura e janelas

O ponto de entrada STA 499 habilita estilos visuais, define SetCompatibleTextRenderingDefault(false), cria frmMain em IL_000B e entra em Application.Run em IL_0010. O construtor 85 chama a base e 84. A inscrição em 84/IL_1F8D conduz ao Load 86. Ele desativa CheckForIllegalCrossThreadCalls, inicializa configurações (113), idioma (115), botões (164), título (1089) e dicas. Desativar a verificação não sincroniza os acessos entre threads.

| Janela | Desenho inicial | Funcionamento |
|---|---|---|
| frmMain | 986 × 588, centralizada, sem borda ou caixa de controle, título FMRTE v1.0 | Enter aciona btnSearch. panelEditType começa desabilitado em 84/IL_07C3. panelEditor ocupa 717 × 428 em (273,127). |
| frmOptions | 367 × 124, centralizada no pai, sem caixa de controle | 168/IL_000D abre ShowDialog. Ao confirmar, 68 descarta o retorno da gravação. O chamador descarta páginas em ordem inversa, solicita coleta e reaplica 115. Cancelar (69) evita essa recarga. Dispose do diálogo em IL_0064. |
| searchForm | 377 × 70, AutoSize, FixedDialog, CenterParent | Enter pesquisa e Esc rejeita. 484 revela resultados quando há itens. 495 devolve o inteiro selecionado ou cancela. 496 cancela. |
| frmLoading | 346 × 86, FixedToolWindow | Sem referência direta ao construtor 78. Load 79 retorna. 80 oculta, 81 define estilo 2 e 82 altera texto. Não se encontrou chamada direta a esses auxiliares. |

Os [13 locais modais](dialogos.csv) incluem opções e [12 pesquisas](../pesquisa/dialogos.csv). O inteiro da pesquisa pode representar índice de equipe ou ponteiro de nome ou pessoa, conforme o chamador. Não foi identificada chamada explícita a Dispose do formulário nas 12 pesquisas. A coluna IL_dispose registra ocorrências no chamador e exige conferir o objeto receptor.

## Carregamento e recarga

O clique em 84/IL_199C aponta para 132. O método 87 não é o destino. A [análise de inicialização](../inicializacao/README.md) detalha retornos e perfis.

1. 132 zera gameLoaded. 134 prepara a barra com Loading... e máximo totalZones, definido como quatro em 583. Em IL_0039 e IL_004A, 132 associa conclusão a 137 e progresso a 133 antes de chamar 585 em IL_0051.
2. Com retorno 1, IL_0067 associa 137 de novo. Não foram encontradas chamadas aos removedores 580 e 582. O número de disparos observáveis depende da ordem de execução e das cargas anteriores.
3. Em 611, Changed antecede Sleep(300). O contador de zonas avança sob mutex. A igualdade com totalZones define loadComplete, limpa o intervalo e conduz a Completed. Fora da igualdade, loadComplete recebe falso.
4. 137 usa dataLoaded, solicita balão de 1.000 ms em IL_003F, habilita panelEditType, marca gameLoaded e chama 135 para ocultar a barra. 136 verifica InvokeRequired ao desabilitar. O início de 132 não limpa explicitamente o histórico nem desabilita o painel. Pesquisa e salvamento consultam indicadores distintos.

## Pesquisa, histórico e atalhos

O RID 89 limpa resultados e verifica loadComplete. TryParse separa o caminho numérico 94 do textual 95. Este liga três BackgroundWorkers de clubes, comissão e jogadores aos trabalhos 101–103 e conclusões 96, 98 e 99. Não há referência direta a 97 e 100. As listas listSearchResult e listItems começam em (6,195). BringToFront e SendToBack alternam a exposição.

| Entrada | Efeito observado no [histórico](historico.csv) e na navegação |
|---|---|
| 108, resultado | Com índice maior que −1 e tipo diferente de z, adiciona nome e par (inteiro, caractere) a listItems, exibe Key e envia resultados para trás. Não chama 110 diretamente. |
| 1142 e 1143, elenco | Duplo clique ou lote usam a célula 0 e 772 para converter ponteiro em índice, célula 1 para o nome e tipo p. Falta a mesma guarda de −1 nesse caminho. |
| 167 e 166 | A seleção recupera dados por 111 e 112 e chama 110. Limpar remove itens das listas sem desfazer a página aberta. |
| 170 e 171 | Próximo e Anterior usam NextNode e PrevNode. Sem irmão disponível, a seleção permanece. |
| 169 e 1098 | Com gameLoaded, consultam o objeto atual. Uma equipe encontrada segue como c. Os demais caminhos procuram jogador p, nação n e liga l. Não há ramo específico de técnico. |

Endereços de 1098 por build em hexadecimal — 44497 usa 023DD7CC, 48774 usa 019043DC e 52395 e 52512 compartilham 0191C57C.

clickableLabel encapsula LinkLabel. Os RIDs 33–59 expõem propriedades. 60 exige Clickable e Index diferente de −1 e chama 110 no ParentForm. 61 encaminha movimento do mouse. 1090 desabilita o clique do título, 1091 configura n e 1092 configura c ou l. Esses atalhos não passam pela inclusão de 108.

## Ciclo das páginas

110 guarda o Name selecionado em IL_001E, inicia a atualização, limpa e reconstrói a árvore. Depois de EndUpdate em IL_0C3B e ExpandAll, percorre raízes em IL_0C76. O retorno de 109 é descartado, permitindo que uma seleção posterior substitua outra. A alternativa padrão é o primeiro filho da primeira raiz.

A [matriz de páginas](paginas.csv) liga a criação do nó em 110 ao AfterSelect 116, à chave, ao auxiliar e aos métodos virtuais de carga e gravação. O índice vem de Parent.Name. São 21 chaves distribuídas por 29 rotas.

| Contexto | Páginas | Particularidade |
|---|---:|---|
| Técnico | 4 | Inclui relações |
| Treinador humano | 3 | Detalhes, atributos e contrato |
| Jogador-técnico | 7 | Combina as duas famílias de atributos e usa contrato de técnico |
| Jogador | 7 | Inclui central de clonagem |
| Nação | 2 | Reutiliza o elenco |
| Clube | 3 | Inclui filiações |
| Seleção pelo caminho c | 2 | Detalhes nacionais e elenco |
| Liga | 1 | Depende da presença de Standings |

A chave playerStaffPrefMoves grava playersPrefMoves em currentPage. Não se encontrou leitura direta desse campo. Em 116, seleção nula retorna. Uma chave desconhecida segue pelo descarte em IL_04FC, duas limpezas e coleta.

Os auxiliares 117–130 convertem o índice, descartam os controles do fim para o início, limpam o painel, criam o novo controle e solicitam coleta. Somente 129 carrega antes de adicionar. Os demais adicionam antes da carga virtual 4. Há 14 páginas derivadas de commonUserControl e um controle filho relation adicionado em 1154/IL_00C2. Não se encontraram chamadas diretas a unLoad 6, 262 e 421.

**Salvar não comprova persistência.** O RID 131 verifica gameLoaded, despacha save virtual 5 e apresenta saved após o retorno, sem conferir uma escrita. clubsPlayers e cloneCenter herdam o retorno vazio de 5. Operações próprias de seus botões seguem fluxos independentes. A troca de página não aciona salvamento automático.

## Eventos e edição

Há 80 inscrições Click, 196 Enter, 194 Leave, 165 Validated e 12 Load. Todos os 78 Button têm Click. Em frmMain, 51 inscrições no desenho apontam para 41 destinos. Com as dinâmicas são 60 e 49. Eventos diferentes podem compartilhar destino, como em picClose. Dezoito inscrições alcançam 17 métodos cujo corpo efetivo só retorna, entre eles 236 na classificação, 494, 70, 71 e 570.

Os [194 locais de vinculação](bindings.csv) incluem 145 chamadas com três argumentos e 49 com modo explícito, das quais 46 OnPropertyChanged e três OnValidation. Atualizar o objeto vinculado e persistir na memória do jogo são etapas distintas.

| Carga | RID | Vínculos |
|---|---:|---:|
| Atributos de jogador | 1133 | 54 |
| Atributos da comissão | 205 | 40 |
| Posições | 394 | 25 |
| Informações da comissão | 263 | 23 |
| Pessoa | 422 | 23 |
| Clube | 577 | 19 |
| Nação | 1161 | 10 |

## Arraste, bandeja e encerramento

138 recebe MouseMove da janela, panelTopBar, panelToolBar, topBarSubPanel e título via 61. Sem botão esquerdo (1048576), arma isFirst e mantém toBlock. isFirst começa falso. Quando armado, o primeiro movimento pressionado guarda a posição e retorna. Nos seguintes, a janela soma o deslocamento apenas se toBlock estiver falso. A posição anterior é atualizada mesmo no passo ignorado e toBlock alterna. Soltar e voltar a arrastar pode conservar a alternância.

140–141 usam ImageList. Em 143–146 e 148–163 aparecem descarte do fundo e leitura por FromFile no diretório de trabalho. A proteção em 164 é localizada em btnOptions. 172–174 chamam Process.Start para links e absorvem exceções. A auditoria não abriu os destinos.

| Ação | Evidência |
|---|---|
| Criar bandeja | 84/IL_00B1 cria trayIcon. IL_0A0A atribui o ícone, IL_0A26 define visibilidade e IL_0A3D registra o duplo clique. |
| Minimizar | 147 atribui WindowState 1. Não há Hide nesse caminho. |
| Duplo clique | 165 chama Activate e BringToFront. Não há atribuição explícita a Normal. O resultado visual depende do Windows. |
| Fechar | 142 chama Close. 83 descarta o contêiner e chama a base. Não foi identificado FormClosing registrado nem espera explícita pelos workers, remoção dos delegados de carga ou ocultação manual do ícone nesse fluxo. |

## Reprodução e limites

Na raiz do repositório, execute `python tools/verificar_interface.py`. O [verificador](../tools/verificar_interface.py) regenera as projeções em diretório temporário, compara os arquivos byte a byte, percorre a hierarquia, confere tokens e rotas e interpreta trechos CIL com objetos simulados para arraste, ativação, minimização, fechamento, irmãos e links. O [gerador](../tools/interface.py) produz as tabelas e o SVG.

Na execução com a imagem original foram conferidas as 76.520 instruções do inventário geral por posição, operação e operando. Essa conferência não representa cobertura dinâmica. Permanecem sem ensaio real a renderização WinForms, o foco e a restauração pelo Windows, o escalonamento das threads, a persistência em disco e as interações com partidas nas quatro builds. As divergências ficam registradas para a modernização.
