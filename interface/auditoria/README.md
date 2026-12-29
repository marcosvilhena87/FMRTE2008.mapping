# Fase 10.1 — Auditoria consolidada da interface

Base da [Fase 10](../README.md) no commit 2f2a880. A auditoria usa o mesmo FMRTE.exe e o inventário CIL original. Nenhuma correção no editor. A principal conclusão é que a interface sinaliza o término de chamadas. As mensagens saved e searchFinished, isoladamente, não confirmam que os dados foram gravados ou que todos os trabalhos terminaram sem erro.

## Inscrições e destinos

A varredura partiu das chamadas add_ nos 446 métodos dos 21 tipos visuais. Cada ponto foi reconciliado por RID e IL com a matriz anterior, conferindo o token de ldftn, a criação do delegado, o nome do evento e o corpo de destino. A identificação do emissor vem do [inventário original](../eventos.csv). Os eventos internos dos scanners fora dos tipos visuais não integram os 715.

| Medida | Resultado |
|---|---:|
| [Pontos de inscrição](inscricoes.csv) | 715 |
| No desenho / pesquisa / botão de carga | 706 / 6 / 3 |
| [Nomes de eventos](frequencia.csv) | 24 |
| Destinos distintos com corpo efetivo / vazios | 175 / 17 |
| Inscrições com corpo efetivo / vazias | 697 / 18 |

[Todos os destinos vazios](vazios.csv) executam somente ret após excluir nop. A ausência de trabalho naquele evento não implica ausência de funcionalidade do controle. Por exemplo, a seleção de searchForm chega a 494, mas a confirmação é tratada em 495.

| Evento | RIDs vazios | Inscrições |
|---|---|---:|
| Load | 79, 192, 260, 273, 419, 483, 547, 1120, 1150 | 9 |
| Enter | 286, 570 | 3 |
| SelectedIndexChanged | 70, 494 | 2 |
| TextChanged | 207, 285 | 2 |
| CheckedChanged | 71 | 1 |
| CellContentClick | 236 | 1 |

O RID 570 atende tanto txtTeam_LastPosition quanto txtTeam_reputation. Nenhum dos 80 Click termina diretamente em um manipulador vazio. Isso não garante efeito em todos os ramos.

## Histórico e descarte

- 108 rejeita SelectedIndex ≤ −1 e o marcador z. O teste é da posição selecionada na lista. O inteiro guardado no par não é validado ali. IL_0044 acrescenta o item sem deduplicação e IL_0050 envia a lista de resultados para trás.
- 1142 e 1143 acrescentam entradas p a partir do índice retornado por 772. Não filtram o retorno −1. A seleção de uma entrada em 167 chama 110 em IL_0036. O atalho 60 também chega a 110, sem incluir o item pelo RID 108.
- 166 limpa resultados e histórico em IL_000B e IL_001B. Não descarta a página ativa. 170 e 171 percorrem irmãos da árvore. A recarga 132 não invalida explicitamente os índices antigos. A reutilização de uma referência obsoleta depende da sessão.
- Os [14 auxiliares, nas 29 rotas](rotas.csv), verificam TryParse antes de descartar. Falha de conversão retorna antes da troca. No caminho válido percorrem os controles de trás para frente, chamam Dispose e limpam duas vezes. Só 129 carrega antes de adicionar. Uma exceção na carga pode, portanto, encontrar o painel em estados diferentes. Não há salvamento automático nesse percurso.
- Opções confirmadas passam por 168/IL_003B, Clear, Collect e recarga de idioma. Cancelar desvia para o descarte do diálogo em IL_0064. Nos 12 outros [locais modais](../dialogos.csv) não há descarte explícito equivalente do diálogo. Isso não comprova vazamento.
- Os [21 métodos Dispose](descarte.csv) distinguem o recipiente de componentes da chamada à base. Collect solicita coleta e não certifica a liberação de uma instância ainda referenciada por um delegado.

## O que Salvar confirma

131 exige gameLoaded e percorre panelEditor.Controls. Para cada commonUserControl, IL_003A chama save virtual e IL_004F atualiza o texto após retorno normal. Se nenhum controle qualificar, esse caminho não atualiza a mensagem. Uma exceção propagada interrompe o percurso. Não há confirmação transacional do conjunto.

| Rotas | Evidência |
|---:|---|
| 22 | Caminho estático até escrita após resolver o save da página |
| 3 | Relações de técnico, híbrido e jogador exigem resolver também o controle filho |
| 4 | Elencos de clube, seleção e nação, além de cloneCenter, herdam 5, que só retorna |

A [matriz](rotas.csv) mostra um caminho possível por rota. Em relações, 1155 chama 1152, que testa cada filho e despacha 5 em IL_0032. Para relation criado em 1154, o destino é 557. Este chama 1332 em IL_0039. As quatro chamadas de escrita de 1332 são seguidas de pop. Uma coleção vazia também permite retorno normal. Ver [relações](../../player/relacoes/README.md). O percurso estático não testa condições de entrada, quantidade de linhas, sucesso da escrita ou releitura. Ações próprias dos botões de elenco e clonagem permanecem independentes.

## Carga e concorrência

132 registra Completed em IL_0039 e Changed em IL_004A antes de chamar 585 em IL_0051. O retorno 1 acrescenta Completed em IL_0067. Os retornos −2, −1 e −3 seguem para mensagens e 136, sem desfazer inscrições. 579 e 581 combinam delegados estáticos. Não há referências diretas aos removedores 580 e 582. 583 reinicia os contadores e loadComplete, preservando os delegados.

| Sequência a partir de delegados vazios | Changed acumulado | Completed acumulado |
|---|---:|---:|
| Uma falha tratada | 1 | 1 |
| Um sucesso | 1 | 2 |
| Uma falha e um sucesso | 2 | 3 |
| Dois sucessos | 2 | 4 |

Para A tentativas que passaram pelas inscrições iniciais e S retornos que executaram a segunda inscrição, são A e A + S entradas, supondo a mesma aplicação e sem remoção. São tamanhos das listas após esses passos. Uma conclusão pode ocorrer antes da segunda inscrição. Não se pode deduzir a quantidade de balões exibidos.

585 aciona equipes, ligas, jogadores e pessoas. 587 incrementa diretamente. 607, 608 e 609 incrementam por conclusão. Os outros dois chamadores de 611, 606 e 610, pertencem aos iniciadores 589 e 588 sem referência direta. Não se devem somar seis zonas ativas.

Em 611 o progresso ocorre antes do mutex. WaitOne em IL_0016 antecede Sleep(300) em IL_0021, ainda sob exclusão. O contador é copiado e o mutex liberado em IL_003E **antes** da comparação em IL_0049. Uma execução atrasada com cópia inferior ao total pode escrever falso em IL_006D após outra ter escrito verdadeiro e disparado Completed. É uma possibilidade de intercalação. 137 define gameLoaded, enquanto 89 consulta loadComplete. Os indicadores podem divergir.

133 atua na barra e 137 no texto, bandeja e painel. 86 desativa a verificação de acesso entre threads. Apenas 136 consulta InvokeRequired no inventário. Essa proteção é local ao desligamento da barra.

| Pesquisa 95 | DoWork → rotina | Conclusão | Ordem de início |
|---|---|---:|---:|
| Jogadores | 101 → 106 | 98 | 1 |
| Clubes | 102 → 107 | 99 | 2 |
| Comissão | 103 → 104 | 96 | 3 |

Cada 95 substitui searchMutex e cria três workers locais. As rotinas leem txtSearch e manipulam listSearchResult diretamente. Os métodos de conclusão aguardam o mutex, incrementam a barra e indicam searchFinished ao atingir o máximo. Não consultam Error ou Cancelled. Não há finally protegendo ReleaseMutex nesses três métodos. Uma nova pesquisa sobreposta poderia compartilhar barra e resultados. A ordem de início não determina a ordem de conclusão.

## Encerramento

147 minimiza. 165 pede Activate e BringToFront sem definir Normal. 142 chama Close. No descarte gerenciado de 83, o contêiner, quando presente, é descartado em IL_0011 antes da base em IL_0018. A bandeja pertence ao contêiner. A ausência de Hide explícito não implica ícone permanente. 499 usa Application.Run com a janela principal.

Não foram localizadas chamadas a Join, CancelAsync ou inscrição add_FormClosing. A janela não desfaz explicitamente as inscrições estáticas de 132. Uma referência ao formulário pode persistir enquanto o processo estiver ativo. O código não garante que todos os callbacks terminaram antes do descarte. O tempo efetivo de saída do processo, callbacks tardios, foco e remoção visual do ícone exigem observação no Windows.

## Verificação

Os [1.459 registros CIL](fluxos.csv) cobrem os métodos selecionados por tema. Para os demais, consulte [métodos e listagens](../metodos.csv). Na raiz, execute em Python sem otimização, com assert habilitado.

```sh
python tools/verificar_interface.py
python tools/auditar_interface.py
```

O [auditor](../../tools/auditar_interface.py) compara os seis CSV byte a byte. A opção --gerar os atualiza. Para conferir a imagem, acrescente os diretórios do executável original e do leitor já usado na Fase 10, nessa ordem. A execução com a imagem conferiu as 76.520 instruções. Não houve execução gráfica ou alteração de partida. A auditoria é comum às quatro builds e não constitui homologação dinâmica individual.
