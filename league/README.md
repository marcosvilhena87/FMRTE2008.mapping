# Fase 08 — Competições e classificação

O FMRTE abre uma competição pelo índice e edita sete estatísticas por equipe na primeira estrutura de fase alcançada. A posição é lida separadamente. O jogo dispõe de critérios próprios para classificação. Alterar pontos na grade não executa esses critérios.

## Evidência e alcance

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A comparação nativa usa o fm.exe 8.0.2.52395 fornecido, PE32, base 0x00400000, SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d. As outras builds são perfis do editor. Não houve execução do jogo, alteração de partidas ou publicação dos binários.

O [inventário](inventario.csv) cobre 116 membros e 48 métodos centrais. Os tipos são Leagues (287–301), League (302–306), Standing (307–327) e leagueStandings (230–236). Standings é o campo público 0x04000163 de League, um vetor Standing[]. A classe adicional com esse nome não existe no inventário.

Os [98 métodos](metodos.csv) incluem integrações e primitivas. As 4.833 instruções em [CIL 0](cil0.csv) e [CIL 1](cil1.csv) têm RID, IL, bloco, operando, símbolo, região protegida e sucessores ao fim do bloco. [Chamadas](chamadas.csv) registra destinos MethodDef declarados, inclusive referências de delegados. As [referências externas ao núcleo](referencias.csv) permitem conferir os consumidores. Despacho virtual exige seguir o tipo concreto.

## Descoberta e identidade

|Build|RID 293|Busca decimal|Marcador decimal|
|---|---|---:|---:|
|44497|0059|22399872|22400372|
|48774|0044|22558192|22558692|
|52395|002F|22638928|22639428|
|52512|001A|22638928|22639428|

Em [perfis](perfis.csv), todos os casos chamam 291 apesar do sufixo 8_0_2v2. O caminho padrão retorna −1. A igualdade dos dois últimos pares prova reutilização no editor. Na 52395, os endereços 0x1597150 e 0x1597344 coincidem com as tabelas virtuais de DATABASE_TABLE de COMP e DEL_STEP_ARRAY de ponteiros COMP. A busca inclui a infraestrutura genérica de competições.

D representa leitura de 32 bits. Deslocamentos são decimais e os sufixos IL são hexadecimais.

1. 301 zera endereço e tamanho estáticos. 585/0097 inicia 591, que chama 293 em 0068. Para cada ocorrência, 608/0019 lê H = D(hit+4) e 0022 compara D(H) com o marcador. Em 0031, 292 armazena LL = D(H+4) e tamanho = D(H+8). A última correspondência vence. 608/0040 incrementa o progresso mesmo sem correspondência.
2. 294/000B resolve L = D(LL+4i) sem validar i. 295 lê o ID em L+20. 296 resolve o nome. Não há chamada direta a 295 ou 296 no conjunto de referências. 305 copia o ID para 302 e guarda D(L+60), mas 303 consulta novamente 298 e 299. Para X = L+60 o texto começa em D(D(X)+8), lido por 594 em blocos Unicode de 32 bytes.
3. 297/001D–0028 procura o ponteiro enquanto i < tamanho − 1. Retorna −1 inclusive para o último elemento. Não há prova de que a última vaga seja sempre sentinela. 169/005A e 110/0A69 usam a busca. Se −1 chegar a 294, o cálculo alcança LL−4.
4. 305/0032, 0039 e 0043 obtêm A = D(L+208), B = D(A), S = D(B+52). Só o primeiro ponteiro é seguido. Faltam testes de nulidade e de tipo da fase. 0059 usa um byte em S−4. Com zero, uma nova League fica com Standings nulo. Com valor positivo, 006C–00A6 cria uma linha por R = S+80j, diretamente, sem desreferenciar R. 325 chama 326.

## Integrações e interface

Club carrega a competição de T+84 (1053/0140). 1028 devolve texto vazio para ponteiro zero ou consulta 298. A posição anterior em T+96 é independente. 577 usa LeagueName. 110/0A44–0A70 habilita o link para nome não vazio e passa índice e caractere l a 1092, que configura Index e Type. 110/0BBE–0C1D constrói League e só inclui a página de classificação com vetor não nulo. 116/02A3 aciona 128, que interpreta o índice e instancia o controle em 004D. O carregamento virtual em 0076 chega a 234, que resolve e constrói novamente a competição e vincula o vetor em 002F.

Standing.TeamName passa de R+0 para T. 310 → 1001 → 974 → 980 usa Y = D(T+56)+56 e o texto em D(D(Y)+8). Aplica o caminho do nome curto de clube sem checar o subtipo por 1004. Não se comprovou que uma seleção nesse percurso produza nome válido. NationLeagueStandard em N+247 (540/0069 e 541/0072) é independente. Não há vínculo de país organizador ou nível da divisão deduzido desse byte.

A [grade](grade.csv) tem 19 vínculos explícitos, dez ocultos. 231 impede adicionar e excluir linhas, permite reposicionar colunas e desativa geração automática. 233 carrega [nove rótulos](idiomas.csv) 8500–8508. GS significa gols sofridos em português e marcados em inglês. 236 apenas retorna. 307 expõe posição, 309 permite alterar TeamPtr no objeto, mas 327 não o grava.

## Auditoria por linha

|Campo|R +|Tipo do editor|326 IL|327 IL|
|---|---:|---|---|---|
|TeamPtr|0|Int32|000F|—|
|Position|4|Byte + 1 módulo 256|009F|—|
|GamesPlayed|21|Byte|0021|0012|
|Wins|22|Byte|0033|002A|
|Draws|23|Byte|0057|005A|
|Losts|24|Byte|0045|0042|
|GoalsScored|26|Byte|007B|008A|
|GoalsAllowed|28|Byte|0069|0072|
|TotalPts|30|Int16|008D|00A2|

A [matriz funcional](funcional.csv) inclui também TeamName. Em [operações](operacoes.csv) há 27 leituras e sete escritas de competição por perfil, mais seis leituras e uma escrita de integração. São locais de chamada, não frequências em execução. Os endereços simbólicos foram anotados pelo fluxo de pilha. Em 326/00AC a carga adicional do deslocamento de pontos é descartada.

131/003A → 235/0006 → 306/0015 → 327 percorre todo o vetor se a contagem for positiva. Mesmo linhas intactas podem sobrescrever mudanças posteriores do jogo. 605 → 1412 usa comprimento menos um sobre os dois bytes de GetBytes, enquanto 604 → 1413 usa ambos. Os wrappers descartam o retorno nativo e 327 descarta as sete contagens. O status em 131/004F não garante sucesso. Não há releitura, reversão, atualização de posição, validação de J = V+E+D ou recálculo de pontos nessa rotina.

## Arquitetura nativa da 52395

[Herança](heranca.csv), [tabelas virtuais](tabelas.csv) e [slots verificados](slots.csv) distinguem a competição da fase. BRA_NAT_FIRST, BRA_NAT_SECOND, BRA_NAT_THIRD, BRA_CUP e EUR_CHAMPIONS_LEAGUE derivam de ACTUAL_COMP → COMP → DATABASE_RECORD. Os três níveis brasileiros são classes irmãs. O slot 4 de COMP e dos cinco exemplos lê +20 em 0x1096C90. LEAGUE_STAGE, GROUP_STAGE e CUP_STAGE derivam de STAGE. Há tipos de promoção, rebaixamento e dedução de pontos. A RTTI não determina vagas, destinos, regulamentos anuais ou quais copas oferecem uma tabela compatível.

As [janelas de código x86](nativo.csv) usam VA hexadecimal na base preferida. Em DD0760, slot 44 de LEAGUE_STAGE, o índice com sinal é multiplicado por cinco e deslocado quatro bits, somando D(B+52). DD08FA usa uma palavra de 32 bits em S−4 na destruição com passo 80. Isso não demonstra que a contagem de alocação seja sempre o total ativo. O editor só lê o byte inferior.

DC4120 grava o índice em R+4. DC4144 limpa bytes +20 a +24 e palavras de 16 bits +26, +28 e +30. O campo +20 não é editado. DC4AB3 atualiza jogos, DC4C81, DC4C89 e DC4D3A tratam empates, vitórias e derrotas. DC4AC5 e DC4AD8 somam **16 bits** nos gols, assim como DC4B33 e DC4B46 para o adversário. O editor preserva involuntariamente o byte superior. Assim, 300 (0x012C) aparece como 44 e editar para 50 produz 306 (0x0132).

### Pontuação e desempates

DC4B93 chama DBBF10. DBBF99 segue a configuração em fase+60, com alternativas em +24 a +28 (DBC02C, DBC023, DBC00C, DBC03E e DBC083). DC4BA6 estende o resultado com sinal e DC4BAA/DC4BAF acumulam palavras em +30 com deslocamento adicional 16k e no total da outra linha. Há ajustes condicionais em DC4DE8, DC4E10 e DCD9A7. Não se pode pressupor três pontos por vitória em todas as fases.

* DC9FE3 seleciona DC5CC0. DC5CCF–DC5CDB compara os totais assinados de +30, segundo menos primeiro, favorecendo o maior. Em empate percorre critérios (DC5CF4 e DC5D00), avalia R+16 por DC2200 e compara os resultados até diferença ou esgotamento.
* DC5AD6 usa DC2D60 com passo 80. A função virtual +0x98 determina k para comparar +30+16k. +0x9C e +0xA0 fornecem quantidade e chave. DC2DC3–DC2E0F encaminha 0, 1 e 2 a DC2200. A chave 6 nesse caminho acessa o byte com sinal +69, de significado pendente.
* A tabela DC22C8 de DC2200 encaminha 0 ao saldo de gols, 1 e 5 aos gols marcados, 2 às vitórias, 3/4/6/8 a zero neste auxiliar, 7 a um ramo condicional e 9/10 a DBE240. Isso não fixa a ordem efetiva por campeonato. Permanecem abertas a semântica dos ramos especiais, a seleção da fase ativa e a aplicação por temporada.

## Reprodução e limites

Execute na raiz com Python 3, sem otimização.

```sh
python tools/league.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping --fm /caminho/fm.exe
python tools/verificar_league.py
```

O [gerador](../tools/league.py) confere a imagem gerenciada, os idiomas e o hash nativo. O [teste offline](../tools/verificar_league.py) regenera as tabelas independentes das imagens e interpreta os RIDs 297, 305, 306 e 325–327 com primitivas simuladas. Verifica a última vaga, zero e duas equipes, passo, posição 255 → 0, pontos −1, gols 300 e 511, escrita parcial com retorno zero e continuidade das 14 tentativas. Preserva as inconsistências para futura modernização. Faltam comparação nativa das outras três imagens e testes em partidas, inclusive persistência e reordenação após avanço de data.

A [Fase 08.1](consolidacao/README.md) detalha o vetor de fases, os IDs das divisões brasileiras e o terceiro comparador DC2E60.
