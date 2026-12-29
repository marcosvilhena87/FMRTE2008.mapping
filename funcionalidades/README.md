# Fase 11.8 — Matriz funcional do FMRTE 2008

A [matriz principal](matriz.csv) permite partir de um comando e localizar o evento, o método, a página, o corpo CIL, os possíveis acessos à memória e as restrições conhecidas. O botão Salvar é o exemplo mais importante. Seu resultado depende da página ativa. Em quatro das 29 rotas, o método chamado retorna imediatamente. Nelas, clonagem e alterações de elenco têm comandos próprios.

## Como interpretar a cobertura

A unidade da matriz é o ponto de entrada ou método funcional escolhido. O ID F seguido do RID decimal permanece estável na imagem original. Uma função de negócio pode envolver vários IDs. Um manipulador associado a dezenas de controles aparece uma vez, conservando cada inscrição em [eventos](eventos.csv). Os 311 registros incluem rotinas internas, eventos de apresentação e caminhos residuais. O número de comandos distintos que um usuário vê depende da página e do perfil.

|Acesso estático|Com corpo, sem limitação destacada|Parcial|Corpo vazio|Total|
|---|---:|---:|---:|---:|
|Manipulador com caminho|163|12|16|191|
|Rotina interna ou entrada|64|8|3|75|
|Carga ou gravação de página|15|11|0|26|
|Sem caminho desde Main|16|1|2|19|
|Total|258|32|21|311|

Os 292 pontos com caminho têm ativação possível. A coluna efeito é independente. Vazio indica retorno sem efeito após remover nop. Parcial sinaliza uma limitação específica documentada na seleção de rotas, inclusive problemas dependentes do perfil. Corpo apenas registra implementação. Consulte também os achados, inclusive em linhas sem limitação destacada. Ocultação é uma propriedade de controle e de estado. Residual indica código presente sem rota demonstrada ou substituído no despacho. Inacessível significa sem caminho no modelo da Fase 11.4, sujeito a reflexão e ativação externa.

A [seleção de rotas](rotas.txt) é editorial. O gerador acrescenta todos os destinos das 715 inscrições e os métodos de carga e salvamento das 29 rotas, deduplicando por RID. O [anexo](anexo.csv) dá IDs X a 199 métodos residuais adicionais e 31 rotinas de descarte e inicialização estática fora das árvores de ações. Não é uma lista de novos comandos.

## Caminhos de consulta e edição

|Operação|Entrada|Efeito e condição|
|---|---|---|
|Inicialização|F0499 → F0086|Aplicação, configuração e idioma. O carregamento do jogo depende de outro comando.|
|Carregar jogo|F0132 → F0585|Seleciona perfil, lança equipes, competições, jogadores e pessoas. F0611 conta zonas. F0137 conclui a sessão. F0087 é uma alternativa sem inscrição.|
|Pesquisa principal|F0089 → F0094 ou F0095|ID ou três workers por texto. F0108 acrescenta ao histórico e F0167 reabre. F0169 tenta a entidade atual sem pesquisa direta em Persons.|
|Pesquisa modal|F0484 → F0485 ou F0486|Modo 0 filtra clubes, 1–3 retornam ponteiros de nome somente por texto, 4 pesquisa pessoas, 5 cancela e 6 filtra seleções. F0495 confirma. Ver [consumidores e unidades](../pesquisa/dialogos.csv).|
|Navegação|F0110 → F0116|A árvore oferece páginas dependentes do perfil. F0170 e F0171 percorrem irmãos. F0166 limpa listas e pode conservar a página.|
|Salvar|F0131 → save virtual|O despacho em 131/003A depende do controle ativo. O aviso em 004F não valida a transferência.|
|Clonar|F1084, F1086, F1085|Incluir, remover e executar. Entre os 131 locais aplicáveis há 113 no destino e até 18 associados à origem.|
|Elenco|F1141–F1146|Selecionar, navegar, listar, curar, remover suspensões e inspirar. Os comandos coletivos deixam de fora o último índice. A chegada de cada botão pela rota nacional requer verificação própria.|
|Opções|F0168, F0068, F0069|Abrir, confirmar e cancelar. F0639 persiste configuração. A recarga de idioma não certifica gravação em disco.|
|Janela|F0138, F0147, F0165, F0142|Mover, minimizar, ativar e fechar. O duplo clique não restaura explicitamente WindowState.|
|Atalhos externos|F0172–F0174|Página inicial, ajuda e relato de erro chamam Process.Start. Disponibilidade dos destinos externos não testada.|

### Da página ao campo

1. Localize o perfil em [páginas](paginas.csv). As 29 rotas cobrem 21 chaves e 14 auxiliares. A coluna IL110 identifica a criação do nó e IL116 a chamada do auxiliar. Na página P21 e nas páginas P23, P25 e P28, Salvar chega a F0005. Os IDs P de página são locais a esse arquivo.
2. Consulte [vínculos](vinculos.csv) para os 194 bindings, 19 vínculos de grade e quatro de combo. Os demais acessos manuais permanecem em [referências gráficas de gravação](../operacoes/interface.csv). Use o RID do handler para encontrar a inscrição, inclusive quando vários emissores compartilham o mesmo código.
3. [Pessoas](pessoas.csv) cruza 444 registros de Player e Coach, por build, com as equivalências dos achados antigos da [Fase 11.7](../inconsistencias/origens.csv). O perfil híbrido possui duas perspectivas. A carga parcial de Player ignora o argumento. Loan fica nulo no híbrido. A rota humana não oferece a página de relações. O campo técnico pode ter setter sem transferência pelo save daquele subtipo.
4. [Instituições](instituicoes.csv) reúne 320 linhas por build e campo ou expressão de Club, Team, Nation e Standing. Endereços compartilhados podem ter leituras em outras entidades. Uma célula de escrita vazia indica ausência no recorte. Nation tem seis escritas diretas. A grade de classificação grava sete estatísticas por linha e só percorre a primeira fase.
5. [Opções](opcoes.csv) individualiza os 15 grupos de exclusão de F1085, nove predefinições e 64 posições de bit. O IL dos movimentos individuais pertence ao RID 17. Os 16 bits superiores não têm item gráfico. Os 15 botões de posições são F0379–F0393. Predefinições e ajustes de atributos aparecem nas séries F0195–F0204 e F1123–F1132, com auxiliares no índice de métodos.

### Ocultação, implementação incompleta e resíduos

[Visibilidade](visibilidade.csv) conserva 12 declarações iniciais ocultas e 72 chamadas a set_Visible. As mesmas propriedades podem aparecer nas duas categorias. Em 231 há dez colunas auxiliares ocultas, além das colunas usadas pela grade. Em 1136 a coluna de ponteiro fica oculta. Em 498 a lista de resultados começa invisível e 484 a alterna. Em 263 seis campos exclusivos do treinador humano e seus rótulos podem ser escondidos. Em 280 a rota técnica esconde vinte controles, sem impedir toda conversão em 281. 422 alterna os controles clínicos e 548 a intensidade da relação. Os estados dos pais, dados e eventos ainda condicionam a visibilidade real.

Os 17 manipuladores vazios incluem 16 com caminho e o Load de frmLoading sem caminho. A ausência de ação na seleção F0494 não impede confirmar em F0495. O clique de célula F0236 vazio não elimina os vínculos de edição. A opção de idioma é lida na confirmação mesmo com F0070 vazio. A coluna de efeito da matriz inclui também retornos fora do conjunto de manipuladores.

[Sem caminho](sem_caminho.csv) contém 179 métodos sem entrada, 41 em cadeias sem raiz, três com apenas autorreferência, um slot substituído e um caso de reflexão condicional. Inclui os métodos de busca nacional da janela principal, distintos do diálogo funcional, frmLoading, o comparador por valor, IrregularMemoryScan e MemoryFreeze. As três chamadas diretas em 1394 estão em [interop](../operacoes/interop.csv), fora das 262 gravações dos serviços usuais.

## Como conferir uma conclusão

[Dependências](dependencias.csv) guarda um predecessor por função e método. Para seguir F1144, por exemplo, parta do gravador 749 e retorne ao IL_0085 de 1144. As árvores não atravessam novas inscrições WinForms, Timer.Elapsed, descarte e inicializadores automáticos. As relações completas e seus requisitos estão em [arestas](../alcance/arestas.csv). Para raízes sem caminho, chamadas diretas locais continuam documentadas sem promover a função a acessível.

[Memória](memoria.csv) liga os 725 locais às funções e às expressões nas quatro builds. [Builds](builds.csv) contém 1.244 combinações. Os totais R e W são conjuntos de locais candidatos alcançados no grafo, sem contagem de repetições nem prova de execução simultânea. Em F0131, 262 é a união de páginas alternativas. Para F1085 e F1144–F1146, a [matriz de elencos](../operacoes/coletivas.csv) restringe a escrita aos 131 locais aplicáveis. Os demais caminhos genéricos podem reunir subtipos mutuamente exclusivos. Há 25 leituras sem caminho desde Main e nenhuma das 262 escritas nessa condição.

[Métodos](metodos.csv) aponta para as listagens dos 1.375 corpos e identifica as 46 definições sem CIL. Os 1.421 RIDs e 76.520 instruções foram conferidos. [Achados](achados.csv) cruza 237 referências dos 82 achados. A ligação indireta por método serve para investigação. Por exemplo, uma ação pode compartilhar 749 com clonagem sem executar a seleção de clones. Verifique os pré-requisitos no [catálogo](../inconsistencias/catalogo.csv) antes de atribuir um efeito à ação.

## Reprodução

Use o [verificador](../tools/auditar_funcionalidades.py) na raiz, sem otimização. A primeira forma compara os arquivos locais. A segunda reconfere a imagem original. Acrescente --gerar para regenerar os CSVs.

```sh
python tools/auditar_funcionalidades.py
python tools/auditar_funcionalidades.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
```

Base f6618a487041f5ee18538ff8149d43a913e7f844. Imagens e leitor conforme a [Fase 11.6](../layouts/README.md). A confirmação nativa abrange os recortes da 52395. As builds 44497, 48774 e 52512 têm evidência do seletor e do CIL do editor. A matriz é estática. Abertura de janelas em Windows, execução em partida e persistência não foram homologadas. O editor e o jogo permanecem inalterados.
