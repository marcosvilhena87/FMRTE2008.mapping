# Fase 11.5 — Auditoria transversal de memória

**Os 262 locais de gravação descartam a quantidade transferida.** A mensagem de sucesso pode aparecer mesmo sem comprovação da transferência. Seis locais têm pelo menos um destino diferente da origem do mesmo campo. Outros três usam a mesma largura na leitura e na gravação, mas acessam apenas parte do valor nativo na build 52395.

## Como reproduzir uma conclusão

A chave é o RID decimal do método chamador e o IL hexadecimal da chamada. Filtre [locais](locais.csv) por essa chave para conferir método, argumentos, instrução seguinte, campo e caminho desde Main. Procure a mesma chave na build e use a contraparte em [pares](pares.csv) para escolher o perfil. [Interface](interface.csv) identifica o campo gerenciado, acessores, controles, referências e comandos. [Rotas](rotas.csv) mostra um caminho possível por comando e gravador. [Serviços](servicos.csv) liga o auxiliar à API e [interop](interop.csv) separa as 77 chamadas da camada inferior, incluindo abertura, fechamento, consultas e scanners.

|Build|Tabela de jogadores, RID 758|Base de atributos comum / híbrida|Tela, RID 1098|R potenciais|W potenciais|
|---|---:|---|---|---:|---:|
|[44497](build_44497.csv)|39714916|D(P+200) / D(P−92)|0x023DD7CC|430|262|
|[48774](build_48774.csv)|28339108|D(P+204) / D(P−88)|0x019043DC|430|262|
|[52395](build_52395.csv)|28437836|D(P+204) / D(P−88)|0x0191C57C|430|262|
|[52512](build_52512.csv)|28437836|D(P+204) / D(P−88)|0x0191C57C|430|262|

Cada arquivo conserva 725 locais. Das 463 leituras, oito ficam fora do ramo selecionado (duas em 1098 e seis em 1099) e 25 não têm caminho no [grafo](../alcance/README.md). Potencial significa que esses dois filtros passaram. Guardas, subtipo, estado da sessão e página ativa ainda condicionam a execução. Uma chamada em laço pode ocorrer muitas vezes. O RID 587/0012 repete a leitura da raiz e descarta o resultado. O RID 757 lê a raiz e o tamanho em +4.

D(x) lê um ponteiro de quatro bytes. Os deslocamentos são decimais. P representa a referência da pessoa entregue ao editor, V o vetor indexado em V+4i. Coach 0, 1 e 2 indicam técnico, híbrido e humano. Os símbolos são locais ao domínio. Em Club, T é a equipe e F = D(D(T+56)+284). Em Standing, a linha j começa em D(D(D(L+208))+52)+80j, seguindo somente a primeira fase. As colunas cadeia_R e cadeia_W expandem as bases dos pares. Para leituras auxiliares, as expressões locais e eventuais aliases seguem os mapas de [Player](../player/consolidacao/README.md), [Coach](../coach/README.md), [Club](../club/README.md), [Nation](../nation/README.md) e [League](../league/README.md). A expressão da pilha termina em argumentos e variáveis locais. Uma cadeia simbólica não comprova validade do endereço.

## Reconciliação por campo

O verificador compara token de campo, auxiliar e largura antes de classificar o endereço. Cada build tem 667 comparações por contexto, sendo 602 iguais, 57 apenas de leitura e oito divergentes. Há repetição de locais entre perfis e domínios. Os 262 destinos têm 267 locais de leitura associados. Os outros 196 incluem buscas, índices, ponteiros e campos de consulta. Ausência de par por si só não caracteriza omissão de gravação.

|Locais W distintos|Resultado nas quatro builds|
|---:|---|
|256|Mesmo endereço nos contextos comparados|
|2|MAC/MAD invertidos em ambos os perfis|
|4|Identidade simétrica no jogador comum e divergente no híbrido|

[As 32 divergências por contexto](divergencias.csv) permitem verificar os seis locais sem agregar os perfis.

* O RID 844/01D9 lê direita em A+49 e 845/01F2 grava em A+48. Centro segue de 844/01F0 em A+48 para 845/020A em A+49. Reenviar valores diferentes já basta para trocá-los.
* Em 747/01D0, 01E2, 01F4 e 0206, primeiro nome, sobrenome, nome comum e país do híbrido vêm de P+44, +48, +52 e +80. Em 749/00E6, 00FE, 0116 e 012E os destinos são P+280, +284, +288 e +316. O desvio é +236. O componente técnico tem rota própria. P+48 ainda é interpretado como ponteiro clínico B. As escritas B+20 e B+32 dependem de marcadores. Não se presume qual objeto foi atingido em partida.
* A [comparação técnica](../coach/consolidacao/README.md) separa a diferença de oito bytes nas cinco leituras de habilidade e reputação do híbrido. O RID 1233 pula essas gravações nesse perfil. Personalidade compartilhada pode ser reenviada por instâncias com valores desatualizados.
* Em [Club](../club/consolidacao/README.md), 1024/0069 lê gasto salarial em F+192. A alteração em 578 fica no objeto. A reconstrução da máscara de filiações em +12 pode perder bits. Em [League](../league/consolidacao/README.md), gols feitos e sofridos usam R+26 e R+28. Ambos têm dois bytes nativos na 52395. O percentual F+72 tem quatro. O editor usa um byte nos três casos. O [teste sintético](larguras.csv) começa em 356, lê 100 e escreve 50. O resultado completo é 306 porque o byte superior permanece. É um teste de largura, sem pressupor que 356 seja um percentual válido. As outras builds não receberam confirmação nativa equivalente.

## Propagação e efeitos coletivos

O botão 131 despacha save em 003A. A página determina qual dos 16 métodos gravadores pode ser chamado. A implementação 5 é vazia. O aviso em 004F não depende da contagem transferida. Para 208 locais há vínculo ou conversão mapeada e para os outros 54 há referências da interface. Uma referência pode apenas exibir um valor. O cruzamento por campo inclui consumidores alternativos, sem afirmar que todos participam da mesma ação.

Os [conversores](../preferencias/consolidacao/README.md) afetam 54 atributos de jogador e 15 de técnico. Com fator cinco, 99 pode virar 19 e voltar como 95 se reatribuído. Em 281, 12 caminhos repetem a conversão monetária. Dez chegam a gravadores e dois terminam em GoalBonus no objeto. A título de exemplo, duas multiplicações por 1,45 levam 10.000 a 14.500 e depois a 21.025.

[Coletivas](coletivas.csv) discrimina 131 pontos por build e as respectivas guardas. Os comandos 1144 e 1145 zeram, respectivamente, lesão e suspensão. O 1146 altera condição e ritmo para 10.000, moral e satisfação para 100 e insatisfação para zero. Os outros 126 pontos podem reenviar valores. O limite i < N−1 omite o último índice. Não há comprovação de sentinela. Uma interrupção pode deixar alterações parciais.

Em 1085/0304 a [clonagem](../player/coletivas/README.md) passa por 749. Até 113 pontos apontam ao destino, 12 sem exclusão. Outros 18 continuam na origem, 12 de contrato e seis de empréstimo. As 15 opções selecionam valores e não desligam os gravadores. Relações ficam fora desse percurso. Reenvio indica ausência de alteração específica pelo comando, sem garantia de igualdade com a memória atual.

## Transferências e falhas

|Tipo|R|W|
|---|---:|---:|
|Byte|182|175|
|Int16|65|51|
|Int32, inclusive ponteiros|208|33|
|Int64|3|3|
|Texto Unicode e comparação|4 + 1|0|

594 lê blocos de 32 bytes e 595 solicita duas vezes o comprimento. 605 converte por Int16 e 1412 reduz o comprimento de dois para um. 602–604 passam o comprimento integral a 1413. 596 e 600 não têm consumidores no recorte.

1409 armazena o identificador sem validá-lo localmente. 1411/001B descarta o sucesso nativo e os leitores numéricos convertem o vetor sem exigir transferência completa. Zero pode ocultar uma falha. 1412/0014 e 1413/0012 descartam o sucesso nativo. A contagem por referência chega aos auxiliares e os 262 consumidores fazem pop. 1410 captura falha de fechamento e mostra mensagem. O equilíbrio entre chamadas de abertura e fechamento não garante liberação sob exceção. Não se identificou reversão transacional. As chamadas diretas de MemoryFreeze em 1394/005F, 00B1 e 0103 ficam fora das 262 e sem caminho desde Main. Ver [recursos e scanners](../memoria/README.md).

## Reprodução e limites

[FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de) com SHA-256 e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) basta o leitor CIL e suas dependências. Na raiz, execute o [verificador](../tools/auditar_operacoes.py) com Python sem otimização.

```sh
python tools/auditar_operacoes.py
python tools/auditar_operacoes.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING
```

A primeira forma recompõe e compara os CSV byte a byte. A segunda também confere a imagem e as instruções. Use --gerar para regenerar. O cruzamento reutiliza os mapas anteriores e complementa as leituras de pesquisa, listas e seletores por inspeção CIL. Não houve execução do editor, teste em partida, escrita em processo ou correção de comportamento. A cobertura integral é dos locais estáticos. Persistência, validade de cada ponteiro em tempo de execução e efeitos em partidas continuam sem homologação.
