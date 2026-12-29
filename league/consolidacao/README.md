# Fase 08.1 — Auditoria de League e Standing

O editor escolhe a primeira entrada do vetor de fases e trata a estrutura encontrada como uma tabela de liga. A 52395 tem um vetor tipado de fases, diferentes acessores por subtipo e três caminhos de comparação. O primeiro elemento pode divergir da fase que o usuário deseja visualizar.

A [Fase 08](../README.md) identifica os executáveis, hashes e fontes. Foram conferidos novamente os 98 métodos e 4.833 instruções do recorte gerenciado. As conclusões nativas abaixo aplicam-se exclusivamente ao fm.exe 8.0.2.52395. VA em hexadecimal, campos em decimal salvo indicação 0x. D lê 32 bits. L é a competição, B a fase, S a primeira linha, R uma linha e Q a configuração da liga.

## Três contagens distintas

|Origem|Significado demonstrado|Uso pelo FMRTE|
|---|---|---|
|L+212|Quantidade de ponteiros de fase, byte comparado com sinal|Ignorada|
|B+56 em LEAGUE_STAGE|Limite da busca nativa de equipes|Ignorado|
|S−4|Contagem de 32 bits usada na destruição do vetor|Apenas o byte inferior|

D805E8 instala ACTUAL_COMP. D8060F–D8061B inicializa dados e contagem e instala em L+204 a tabela 015F6A08, RTTI DEL_ARRAY de STAGE*. D7009A–D700B1 chama o slot +0x2C. 50E1A0 valida o índice e lê D(D(L+208)+4i). Já [305](../cil0.csv) em IL_0032/0039 fixa i=0, em 0043 lê S=D(B+52) e em 0059 toma a quantidade em S−4. O corpo não consulta o subtipo, a fase ativa ou a temporada.

Em LEAGUE_STAGE, DD07B0 fornece D(B+52) e o byte B+56 a DBC0D0. A busca percorre linhas de 80 bytes, ignora ponteiros nulos e compara o resultado virtual +0x10 da equipe. Em DD08FA a destruição usa o cabeçalho da alocação. A igualdade das contagens em partidas não foi estabelecida.

Os [slots virtuais](virtuais.csv) mostram o risco de generalizar. No deslocamento de vtable +0xB0, DD0760 calcula S+80i. D7AFC0 em CUP_STAGE limita o índice por uma palavra em B+60 e calcula D(B+56)+8i. E31DC0 em GROUP_STAGE delega primeiro ao slot +0x98. Slots coincidentes entre tipos irmãos não garantem contratos equivalentes. Não se conclui que toda copa ou grupo seja editável, nem que a interface necessariamente abra essas fases.

## Divisões brasileiras e estruturas multifásicas

Os [construtores](divisoes.csv) passam o ID a D805B0 e instalam a vtable da classe. Os valores em L+177 acompanham a divisão nestes três casos. D6BC50 grava L+316, coerente com a quantidade de configurações. A contagem efetiva do vetor fica em L+212.

|Classe|ID|L+177|L+316|Padrão por ramo|Q+11 com os padrões|
|---|---:|---:|---:|---|---|
|BRA_NAT_FIRST|102423|1|1|20|20|
|BRA_NAT_SECOND|107191|2|1|20|20|
|BRA_NAT_THIRD|107192|3|4|128, 32, 16, 8|8, 4, 4, 8|

O [slot 88](fases.csv) fornece as configurações. E9F404 e E9F754 filtram o ramo zero. E9FA23–E9FA36 aceita 0 a 3 e despacha pela tabela EA0A40. Os padrões substituem o sentinela −1. Para a terceira divisão, Q+11 recebe 8 no ramo 0, o byte do parâmetro dividido por 8 e por 4 nos ramos 1 e 2, e o byte direto no ramo 3. Os números são parâmetros de criação. Por exemplo, 128 não demonstra uma classificação única com 128 linhas nem a quantidade de clubes de uma partida específica.

|Origem e ramo|Ação configurada|Destino|Argumento|
|---|---|---|---:|
|Primeira 0|Rebaixamento|Segunda|4|
|Segunda 0|Promoção|Primeira|4|
|Segunda 0|Rebaixamento|Terceira|4|
|Terceira 0|Promoção|Segunda|4|
|Terceira 0|Rebaixamento|ID 1301432|2|
|Terceira 3|Promoção|Segunda|4|

As [seis chamadas](destinos.csv) passam por DC7160 ou DC71C0. DC6C70 e DC6C90 instalam as tabelas de PROMOTION e RELEGATION. F41C00 e F41C40 resolvem o destino via E495B0 e armazenam limites em +12/+13 da ação. A coleção fica em Q+180. Não se somam as promoções dos ramos 0 e 3. As chamadas evidenciam configuração, sem garantir execução cumulativa, alcance por grupo ou vagas efetivadas. O destino 1301432 permanece sem nome confirmado.

## Pontos e desempate

As seis configurações gravam 3 em Q+24 e 1 em Q+27. As inserções na coleção Q+32 seguem **2, 0, 1, 3**. DD366E instala a vtable 0127F2E8. 4BBA90 anexa o byte na posição da contagem anterior e 4BB9A0 recupera por índice. DD0790 fornece a quantidade Q+40 e DD07A0 acessa o vetor. O seletor DD0720 lê k em B+65.

A [matriz das onze chaves](criterios.csv) complementa a fase anterior. Para as configurações brasileiras examinadas, após os pontos, os três primeiros critérios são vitórias, saldo e gols marcados. A quarta chave exige identificar o caminho executado.

|Rotina|Pontos|Desempate e limites|
|---|---|---|
|DC5CC0|R+30|Ordena ponteiros. DC2200 recebe R+16 e a chave 3 resulta em zero.|
|DC2D60|R+30+16k|Ordena registros. Usa R+16 para 0/1/2 e R+69 para 6. Pula 3.|
|DC2E60|R+30+16k|Usa R+16+16k para 0/1/2/7. A chave 3 compara o byte com sinal R+68 em DC2FB6.|

DC9D83 percorre critérios. A chave 3 pode chamar DC58E0 em DC9E0B, que usa DC2D60 e movimenta registros de 80 bytes. DC9EF1 referencia DC2E60. Nesse terceiro caminho, 5 usa R+58, 6 usa R+69, 8 chama DBEC50 e 9/10 invertem a subtração, favorecendo valores menores. DBE240 consulta +19/+20 de um objeto auxiliar ou devolve zero. A chave 4 tem tratamento externo em DC9D9C. As chaves esgotadas podem alcançar outras chamadas em DC3000–DC30C1. Não há base suficiente para nomear R+68 como confronto direto ou atribuir uma regra universal à chave 3.

## Larguras e preservação

A [matriz de 36 campos por perfil](larguras.csv) separa nove campos físicos de TeamName, derivado. As [164 operações](../operacoes.csv) incluem integrações. As 28 escritas próprias de Standing correspondem a sete locais por perfil. A diferença de largura comprovada na 52395 está em +26 e +28. O editor escreve apenas o byte baixo. O resultado de editar para x é 256 × piso(valor anterior / 256) + x. Mesmo sem alteração na grade, o salvamento integral pode repor um byte já desatualizado.

Largura igual não garante interpretação igual. O editor trata vitórias como Byte, DC2237 estende o byte com sinal. Assim 128 seria −128 nesse comparador. A posição 255 aparece como zero e pontos são Int16 com sinal. Os testes de limite não estabelecem que tais valores sejam normais no jogo. Os campos +58, +68, +69 e os blocos adicionais não são sincronizados por 327.

## Reprodução

Na raiz, com Python 3 e as imagens identificadas na fase anterior, sem otimização:

```sh
python tools/league.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping --fm /caminho/fm.exe
python tools/consolidacao_league.py /caminho/fm.exe
python tools/verificar_consolidacao_league.py /caminho/fm.exe
```

O [gerador](../../tools/consolidacao_league.py) combina extração binária e anotações manuais das [janelas x86](evidencias.csv). O [verificador](../../tools/verificar_consolidacao_league.py) aceita execução sem argumento para conferir as matrizes offline. Com a imagem, regenera e compara os sete CSV. O [intérprete parcial](../../tools/verificar_league.py) exercita os quatro perfis com duas fases, inversão de ponteiros, contagem zero, cabeçalhos 256/258, divergência entre contagens e totais 0, 255, 256, 32767, 32768 e 65535 nos dois campos de gols. São testes sintéticos do CIL. Permanecem abertas as outras três imagens nativas, a seleção de fase em partidas, a persistência e a aplicação efetiva dos regulamentos. Nenhuma correção foi aplicada ao editor.
