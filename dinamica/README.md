# Fase 12.1 — Build 52395, ensaios isolados e primeiro piloto

**Estado aberto.** O editor e o jogo não foram executados no Windows nesta etapa. O ambiente de análise é Linux, sem sessão do FM nem runtime Windows. Os testes registrados são interpretações de CIL sobre dados sintéticos. [Fila da 52395](fila_52395.csv) mantém os 82 achados sem homologação em partida. Oito têm ensaios isolados, alguns cobrindo apenas uma condição do achado.

## Primeiro piloto em partida — P07

Baixe a revisão do repositório, extraia o ZIP e abra o PowerShell na pasta que contém tools. Use Python 3.10 ou superior, o FM 8.0.2 build 52395 e o editor original com seus arquivos de idioma. O [coletor](../tools/piloto_52395.py) também funciona como arquivo avulso. Não requer instalar bibliotecas.

```powershell
py -3 tools/piloto_52395.py
```

1. Comece com o FM e o editor fechados. Informe o caminho completo de uma partida .fm já salva. O programa cria duas cópias na mesma pasta com nomes exclusivos, verifica SHA-256 e imprime o caminho do registro. Reserve espaço para quatro cópias. Abra exclusivamente a cópia solicitada. Desligue o salvamento automático, não avance o dia e mantenha o jogo pausado.
2. Escolha um jogador comum, sem função de técnico, com valores diferentes de 1 a 20 nas **novas posições** MAC e MAD. Primeiro informe o centro e depois a direita, mesmo se a ordem visual for inversa. Registre o ID numérico do jogador. Não use o ID da lista, os botões de predefinições, as posições gerais nem a tela de informações pessoais. Se os valores forem iguais, repita a preparação escolhendo outro jogador.
3. Controle A. Carregue o FM no editor uma vez. Leia os dois valores sem usar Salvar no editor. Feche e reabra somente o editor para reler os mesmos dados com o FM ainda aberto. Feche o editor. No jogo, use Salvar como com o nome final indicado. Feche e reabra jogo e editor para conferir o arquivo salvo. O controle precisa conservar os dois valores nas três leituras.
4. Teste B. Abra a segunda cópia inicial. Confirme os mesmos valores e ID. **Clique uma vez em Salvar no editor com a página Posições ativa, sem editar campos.** Nenhum outro salvamento no editor. Repita a releitura com nova instância do editor e a reabertura do arquivo criado por Salvar como no FM. A divergência investigada afeta as cópias. Não use o arquivo resultante para continuar sua partida habitual.
5. Preserve o JSONL e, se possível, capturas da aba em cada leitura. O arquivo inclui hashes, identificadores e início dos processos, ID do jogador e valores digitados. Não inclui a partida nem os caminhos completos. Se houver interrupção, preserve o trecho coletado e inicie outro ensaio com novo prefixo. O coletor não apaga arquivos nem substitui partidas.

O script verifica os binários dos processos por nome e hash e exige sessões distintas. Não injeta código, não lê a memória do jogo, não aciona botões nem verifica automaticamente qual partida foi carregada. O nome da partida, o ID, a aba, os valores e o clique são informados pelo operador. O resultado é um relato assistido. A releitura pelo FMRTE não substitui uma medição nativa independente. A diferença entre hashes de saves não prova alteração de um campo específico.

## Confronto com a matriz estática

A sequência de referência é 394 (vínculos), 844 (leitura), 794 e 792 (getters), 131 (despacho), 395 (página), 845 (escrita). O ensaio interpreta diretamente 844, 794, 792, 395 e 845, sem emular a interface, o despacho de 131 ou os eventos de validação. O ponteiro da estrutura de posições já está resolvido no modelo. Para um jogador comum a [base prevista](../player/posicoes/mapa.csv) da 52395 é D(P+204).

|Observação com MAC 3 e MAD 17|Resultado isolado|Interpretação se observado na partida|
|---|---|---|
|Sem Salvar|3 e 17|Controle estável|
|Salvar uma vez e reler|17 e 3|Inversão imediata|
|Reler e salvar novamente|3 e 17|Segundo salvamento pode esconder o primeiro|
|Falhar somente em 845/01F2|3 e 3|Valor direito não chegou ao destino|
|Falhar somente em 845/020A|17 e 17|Valor central não chegou ao destino|

[24 cenários de posições](posicoes_simuladas.csv) incluem quatro pares, controle, falha de uma transferência, objeto nulo e duas passagens. Para persistência, o par invertido precisa sobreviver à reabertura do arquivo B com controle A estável. O caso de números iguais não discrimina inversão.

[262 cenários M03](falhas_simuladas.csv) substituem uma transferência por retorno zero em cada local, uma de cada vez. Todos os gravadores locais chegaram a ret. Em 244 cenários havia outra escrita direta posterior no mesmo método. Nos 18 restantes, a chamada afetada era a última daquele caminho. Isso não mede taxa de falha, nem simula exceção ou confirmação visual. O índice na arena é sintético.

[12 comparações adicionais](complementos_simulados.csv) cobrem seis achados. P02 compara os quatro destinos de 749 às leituras híbridas estáticas. C02 mede as chamadas diretas de 1233. H01 compara marcadores aceitos com zeros, sem validar o objeto clínico. B04, L03 e L04 preservam o byte alto ao enviar 17 sobre 356, produzindo 273. O valor inicial é um padrão de teste. As evidências de largura nativa permanecem na [Fase 11.6](../layouts/README.md).

## Limites e reprodução

O [interpretador](../tools/ensaio_52395.py) percorre as instruções das listagens conferidas contra o executável. Campos sintéticos usam 17 por padrão, exceto ponteiros, perfis e dados carregados. As chamadas aos serviços de memória são substituídas por acessos em um vetor Python de 8 KiB. As chamadas virtuais aninhadas, exceto 395 → 845, são registradas sem executar o destino. Os gravadores são testados separadamente, sem pressupor que a sessão real alcance todos. O ensaio mede o comportamento local após retornos normais. Asserções verificam a cobertura e comparam resultados com as matrizes. O [teste do coletor](../tools/testar_piloto_52395.py) usa processos e arquivos fictícios.

```sh
python tools/ensaio_52395.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
python tools/testar_piloto_52395.py
python tools/auditar_layouts.py CAMINHO_FM_EXE_52395 DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
```

Sem argumentos o interpretador usa as listagens locais. As assinaturas das duas imagens são as da [revisão independente](../encerramento/README.md). Nenhuma correção foi aplicada. Após o piloto, permanecem abertas a verificação de outros campos eventualmente afetados, a observação independente das estruturas nativas e a validação das demais funcionalidades. Dados sintéticos não devem substituir evidência de partida.
