# Fase 11.7 — Catálogo global de divergências

O [catálogo](catalogo.csv) reúne 82 achados do editor original. As três prioridades críticas são o destino da identidade híbrida, o vínculo de contratos com a origem na clonagem e a interpretação do sobrenome como possível raiz clínica. As duas primeiras têm divergência de endereço ou alvo demonstrada. A terceira exige confirmar o objeto e a guarda antes de afirmar que houve escrita indevida.

|Gravidade|Divergência|Risco|Limitação|Total|
|---|---:|---:|---:|---:|
|Crítica|2|1|0|3|
|Alta|11|23|2|36|
|Média|5|19|9|33|
|Baixa|5|3|2|10|
|Total|23|46|13|82|

Gravidade é uma avaliação de impacto para ordenar a modernização. Crítica indica possibilidade de atingir outra estrutura ou a origem protegida. Alta cobre perda de dados, valores incorretos, interrupção relevante ou estado inconsistente. Média cobre resultado parcial, disponibilidade ou confirmação enganosa. Baixa cobre apresentação, inconvenientes locais e código residual sem ativação demonstrada. Não há estimativa de frequência.

Divergência identifica discrepância entre caminhos, representações ou contratos de retorno. Risco depende de condição ainda não observada, como um valor nulo ou uma intercalação de threads. Limitação registra o alcance da implementação. Nenhuma categoria implica reprodução de dano em partida.

## Como localizar a evidência

1. Filtre [catalogo.csv](catalogo.csv) por entidade, gravidade ou ID. Cada linha reúne causa, impacto, builds do editor, mapa de origem, antecedentes e um teste futuro. M cobre memória, S sessão e janela, Q pesquisa e navegação, P jogador, C comissão, K contratos, R relações, H estado clínico, A ações coletivas, B clubes, N seleções, L competições e F preferências.
2. Use [cil.csv](cil.csv) para localizar as 237 referências por RID decimal e IL hexadecimal. Uma referência pode marcar a entrada do método ou o início de um trecho. A demonstração completa está no mapa indicado. O alcance vem do [grafo global](../alcance/README.md).
3. Consulte [builds.csv](builds.csv) para as 328 combinações. O CIL é do mesmo editor. Uma marca de CIL indica escopo do código, sem demonstrar execução. S10 documenta especificamente o retorno −1 de 969 na 52395. Os demais perfis seguem outros ramos. A coluna de comparação nativa remete a recortes da imagem 52395, sem estender suas conclusões às demais.
4. [ocorrencias.csv](ocorrencias.csv) detalha 486 ocorrências selecionadas. São 262 descartes de retorno, 69 conversões sujeitas ao multiplicador, 32 assimetrias de endereço por contexto, 120 ocorrências contratuais ou sem exclusão na clonagem e três diferenças de largura. Um mesmo local pode aparecer em vários grupos. A palavra comum indica CIL compartilhado pelas quatro builds.
5. [origens.csv](origens.csv) preserva os 27 IDs anteriores de Player e 15 de Coach. Os códigos das colunas de origem pertencem às fases anteriores. Por exemplo, o antigo P04 e o antigo C05 convergem no atual P02. O antigo C12 se divide em K01 e K02. Os números das duas séries são independentes.

## Decisões prioritárias

|ID|Evidência|Critério para a futura modernização|
|---|---|---|
|P02|747 lê P+44, +48, +52 e +80. 749 usa +280, +284, +288 e +316. O desvio de 236 é comum aos quatro campos. 1233 conserva a referência relativa.|Verificar os quatro destinos separadamente, inclusive quando a tela não alterou nomes.|
|A05|1085/0304 chama 749 com até 12 campos contratuais e seis de empréstimo vinculados à origem.|Comparar origem e destino antes e depois de cada combinação aplicável. Reenvio não prova mudança de conteúdo.|
|H02|747/000E e 749/000C usam P+48. 747/01E2 também lê o sobrenome nessa posição.|Identificar o objeto efetivo. Conferir a guarda H01 antes de concluir sobre +20 e +32. Não inferir endereço substituto.|

A [normalização das bases](../layouts/bases52395.csv) distingue a leitura preliminar do ID em P+256 da leitura posterior em P+20. Também explica por que movimentos em P−84 correspondem a O+208. Essa equivalência foi excluída das falhas. A diferença de 16 bytes entre versões em quatro marcadores é uma variação de perfil. H01 trata de outro fenômeno, entre o comparando e a tabela dentro da 52395.

## Dependências e ordem de validação

As [40 relações](dependencias.csv) indicam propagação, condição ou restrição de alcance. Uma seta não prova que o efeito aconteceu. A divergência C01 nas cinco leituras técnicas, por exemplo, encontra uma restrição em C02 porque 1233 omite a gravação dessas palavras no híbrido.

1. Estabelecer uma referência de leitura e confirmação com M01–M06. Uma mensagem de sucesso não serve como resultado esperado de persistência. Testar leitura curta, retorno parcial, ausência de gravador e interrupção entre dois campos.
2. Isolar origem, alvo e subtipo com P02, H01–H02 e A03–A06. Cruzar os 15 grupos de exclusão, os dois perfis de jogador e as guardas. P07 pode ocorrer mesmo quando o usuário preserva posições.
3. Verificar conversões e representação com P06, P09, K01–K02, B04, B06 e L03–L05. A igualdade entre leitura e escrita de um byte não comprova que o campo nativo seja um byte. Comparar o campo inteiro e os vizinhos.
4. Tratar caminhos compartilhados em N01–N03 e L01–L02. O uso de Club sobre Nation documenta leituras questionáveis. Não foi demonstrada gravação financeira nessa rota. A semântica de N+248 permanece aberta.
5. Reproduzir recargas e pesquisas concorrentes com S02–S09 e Q09–Q11. Avaliar separadamente geração da sessão, estado visual e identidade do resultado. Confrontar preferências atuais e arquivo reaberto em F01–F04.

## Escopo e reprodução

A unidade de contagem é o achado funcional. Campos homólogos com a mesma causa podem compartilhar ID. Código sem uso, os [17 manipuladores vazios](../interface/auditoria/vazios.csv), os [offsets sem leitura](../layouts/offsets.csv) e uma função nativa desconhecida não constituem automaticamente defeitos. M08 permanece residual. Não se acrescentaram suas três chamadas às 262 gravações do editor.

A [revisão](revisao.txt) é a classificação editorial. Na segunda coluna, C/A/M/B indicam gravidade e D/R/L indicam natureza. O símbolo @ importa referências dos mapas anteriores. O [verificador](../tools/auditar_inconsistencias.py) valida integridade de referências, cruzamentos e reprodução dos CSVs. Ele não decide a gravidade nem simula as consequências. Execute na raiz, sem otimização.

```sh
python tools/auditar_layouts.py CAMINHO_FM_EXE_52395 DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
python tools/auditar_operacoes.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
python tools/auditar_inconsistencias.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
python tools/auditar_inconsistencias.py
```

A última forma usa apenas os mapas locais. Acrescente --gerar ao verificador da fase para regenerar as saídas. Imagens, hashes e leitor estão identificados na [Fase 11.6](../layouts/README.md). A base da revisão é bff701b9684af4e35d6c654938dad1401452a82b. O catálogo consolida a evidência estática disponível. Permanecem pendentes a comparação nativa das builds 44497, 48774 e 52512 e a reprodução dinâmica dos riscos. Nenhuma correção foi aplicada.
