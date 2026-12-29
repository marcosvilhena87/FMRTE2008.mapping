# Fase 02 — Identificação de versões e gerenciamento de memória

O editor distingue quatro perfis. No caminho de carga da [Fase 01](../inicializacao/README.md), os dois perfis 8.0.2 divergem em quatro campos de identificação de entidades. A seleção independente de clubes tem uma lacuna adicional na v1. As 262 chamadas aos quatro métodos de gravação de ScanFunctions descartam o resultado. Portanto, o retorno da ação de salvar não comprova que todos os dados chegaram ao destino.

**Base de evidências.** [Executável original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Nenhum processo foi aberto. A análise descreve código e metadados da imagem original. Compatibilidade e persistência em partidas reais ficam sem homologação.

## 1. Escopo e leitura das evidências

| Índice | Conteúdo |
|---|---|
| [Tipos](tipos.csv) e [campos](layouts.csv) | 29 tipos, incluindo auxiliares aninhados e argumentos de eventos. 115 campos, constantes de enumeração e layout explícito quando declarado |
| [Métodos](metodos.csv) | 136 métodos do subsistema e 24 métodos de comparação. Dos 160, 122 têm CIL, 32 são fornecidos pelo runtime e 6 são importações nativas |
| [Instruções](instrucoes.csv) | 5.506 instruções com RID decimal, token, posição IL, bloco, operação, operando, símbolo, regiões protegidas e sucessores |
| [Dependências](dependencias.csv) | 1.394 ocorrências de call, callvirt, newobj ou ldftn. Há 715 entradas, 318 vínculos internos e 361 saídas em relação aos 160 métodos |
| [Recursos](recursos.csv) e [exceções](excecoes.csv) | 138 referências selecionadas sobre ciclo de vida e interoperabilidade, 7 catch e 4 finally |
| [Consumidores](consumidores.csv) | 725 usos dos serviços de leitura e escrita, identificados pelo método de origem, posição IL e instrução seguinte |
| [Seletores](seletores.csv) | 36 ramos de nove seletores. As chamadas são RIDs decimais. Nos RIDs 1098 e 1099, a referência é uma string hexadecimal original, não o resultado dinâmico |
| [Comparação por caminho](comparacao.csv) | 359 pares seletor–campo com operandos e prova RID@IL por perfil. Não somar campos repetidos por caminhos distintos |
| [Mapa dos offsets](offsets.csv) | 320 campos com prefixo Offset, identificados por token. Produtores, consumidores e endereços vêm da análise global da fase 00.4 |

As posições IL são relativas ao método. Um campo de metadados sem offset explícito não tem necessariamente deslocamento zero. Nas colunas das builds, uma célula vazia indica ausência de atribuição encontrada naquele caminho. Valores zero, negativos e nomes incomuns foram preservados. Os campos chamados Offset também incluem marcadores e referências globais. Não se deve interpretar toda constante como deslocamento relativo.

## 2. Responsabilidades e conexões

| Componente | RIDs principais | Papel comprovado |
|---|---|---|
| GameVersions | TypeDef 0x02000033 | Enumeração dos quatro perfis. Não declara métodos |
| GameSetup | 960–962 | Seleção, construtor de instância e inicialização estática. canLoad começa falso e não tem leitor direto identificado |
| ScanFunctions | 579–622 | Coordenação, descoberta do processo, sessão, serviços de dados, eventos, contadores e delegados |
| RegularMemoryScan | 1333–1360 | Varredura por regiões, threads, progresso, cancelamento e conclusão |
| IrregularMemoryScan | 1361–1386 | Reavaliação de uma coleção preexistente de candidatos |
| MemoryFreeze | 1387–1397 | Registros tipados e manutenção periódica de valores por temporizador |
| Argumentos de eventos | 1398–1404 | Transporte de progresso, resultados e cancelamento |
| ProcessMemoryReader | 1405–1421 | Processo associado, recursos nativos, regiões, leitura, gravação, tipos de interoperabilidade |

```mermaid
flowchart TD
    UI["frmMain · 132"] --> S["ScanFunctions · 585"]
    S --> G["GameSetup · 960"]
    G --> V["GameVersions"]
    S --> D["Jogadores · 587"]
    S --> R["Equipes, ligas e pessoas"]
    R --> W["RegularMemoryScan · 1341 e 1345"]
    D --> P["ProcessMemoryReader"]
    W --> P
    W --> C["Conclusões · 607 a 609"]
    C --> Z["Contador · 611"]
    D --> Z
    Z --> F["Interface · 137"]
    I["IrregularMemoryScan"] -.-> P
    M["MemoryFreeze"] -.-> P
```

O diagrama resume dependências, sem impor ordem de conclusão. Linhas pontilhadas indicam classes com dependência do leitor, mas sem criação direta identificada pelo editor. A coluna ldftn em metodos.csv separa referências de função de invocações. Ausência de chamadas diretas não demonstra impossibilidade de reflexão.

## 3. Seleção das builds e diferenças efetivas

O RID 585 usa o primeiro candidato da lista montada por 584. O vetor tem o comprimento de todos os processos enumerados. Não havendo título correspondente, seu primeiro elemento pode permanecer zero. O texto de apresentação vem de ProductVersion. Para decidir o perfil, IL_006E–0081 usa FileVersion e a parte privada convertida em texto. O RID 960 compara strings exatas.

| Perfil | FileVersion | Parte privada | Constante | Equipes | Jogadores | Pessoas |
|---|---|---:|---|---:|---:|---:|
| 0 | 8.0 | 44497 | v8_0_0 | 993 | 756 | 1173 |
| 1 | 8.0.1 | 48774 | v8_0_1 | 994 | 755 | 1172 |
| 2 | 8.0.2 | 52395 | v8_0_2v1 | 992 | 754 | 1171 |
| 3 | 8.0.2 | 52512 | v8_0_2v2 | 991 | 754 | 1170 |

Os números das três últimas colunas são os RIDs chamados pelos seletores 996, 758 e 1175. Os quatro caminhos de contratos chamam 365 e os de ligas chamam 291. Os RIDs 1098 e 1099, responsáveis pela tela atual e data do jogo, compartilham a mesma referência entre os dois perfis 8.0.2 em cada método.

Uma parte privada desconhecida mantém o perfil 0 para 8.0 e 1 para 8.0.1. Para 8.0.2 desconhecida ou outra versão, inclusive a string 8.0.0, o aviso conduz ao perfil 3. O seletor devolve true nesses caminhos. O ramo −2 do chamador existe, porém não foi reproduzido por um retorno normal falso do RID 960. Uma escolha com advertência não garante identidade estrutural.

### Campos da abertura principal

| Classificação por token | Quantidade |
|---|---:|
| Mesmo valor atribuído nos quatro perfis | 304 |
| Valor diferente em pelo menos um perfil | 13 |
| Atribuição apenas em seletores alternativos | 2 |
| Sem atribuição direta identificada | 1 |

O conjunto principal usa os RIDs 366, 996, 293, 758 e 1175 e suas inicializações subordinadas, incluindo 967 e 504 por Teams. Os 13 valores variáveis se distribuem entre ligas (1), jogadores (5), equipes (3) e pessoas (4). Os marcadores de clubes e nações das rotinas alternativas e a string financesTrueString são preservados na comparação por caminho, separadamente da contagem principal de offsets.

**Diferenças entre as duas 8.0.2.** Os quatro campos abaixo recebem na v2 um valor 16 unidades maior. Essa diferença local não autoriza deslocar outras constantes. O mapa dos offsets preserva os valores exatos e os tokens dos consumidores.

| Campo | Token | Fonte v1 → v2 | Consumidores diretos |
|---|---|---|---|
| Teams.OffsetNation | 0x040003F2 | 992 → 991 | 1004 e 1005 |
| Persons.OffsetStaff | 0x0400055F | 1171 → 1170 | 1176 e 1177 |
| Persons.OffsetPlayerStaff | 0x04000560 | 1171 → 1170 | 1176 e 1177 |
| Persons.OffsetGamer | 0x04000561 | 1171 → 1170 | 1176 e 1177 |

**Clubes e nações.** Os iniciadores independentes 588 e 589 não possuem chamador direto no inventário. O seletor 969 de clubes desvia o perfil 2 a IL_0077, retorna −1 e não inicializa campos nesse ramo. Já o RID 992 de Teams chama 967 em IL_000A e 504 em IL_000F. Isso inicializa constantes compartilhadas, sem chamar as rotinas independentes de listas. A lacuna de 969 não demonstra uma falha geral de clubes na v1. OffsetClubsList e OffsetNationsList só recebem atribuições nos seletores independentes. Players.OffsetPlayerNationPtr (0x040002F3) não tem leitura nem gravação direta identificada.

Uma segunda classificação, independente das diferenças por perfil, encontra 304 offsets com produtor e consumidor diretos, 15 com atribuição sem leitura direta e um sem ambos. A coincidência do número 304 com a primeira tabela não iguala os conjuntos. Uma constante literal ou cálculo equivalente pode dispensar referência ao token.

## 4. Leitura, gravação e tratamento dos retornos

| RID | Operação | Ocorrências no módulo |
|---|---|---:|
| 594 | readStringValue | 4 |
| 595 | compareStringValueAtPtr | 1 |
| 596 | readStringValue2 | 0 |
| 597 | readByteValue | 182 |
| 598 | read16BitsValue | 65 |
| 599 | read32BitsValue | 208 |
| 600 | readXBytesValue | 0 |
| 601 | read64BitsValue | 3 |
| 602 | save64BitsValue | 3 |
| 603 | save32BitsValue | 33 |
| 604 | save16BitsValue | 51 |
| 605 | saveByteValue | 175 |

As 463 leituras e 262 gravações são locais em código, sem medida de frequência de execução. As gravações internas de MemoryFreeze chamam 1413 diretamente e não integram as 262.

- **Texto.** O RID 594 lê blocos de 32 bytes e encerra ao encontrar dois zeros consecutivos, preservando o primeiro. O RID 596 lê byte a byte até três zeros e retira os dois últimos. Nenhuma das duas condições testa explicitamente o alinhamento de uma unidade UTF-16 ou impõe comprimento máximo. O RID 595 constrói uma expressão regular com o argumento concatenado, sem escape literal identificado. Decodifica o vetor original, embora monte também uma lista com dois zeros adicionais.
- **Leituras numéricas.** Os RIDs 597, 598, 599 e 601 solicitam 1, 2, 4 e 8 bytes. O RID 1411 cria o vetor, chama 1417, descarta o booleano em IL_001B e fornece a quantidade por referência. Os serviços numéricos convertem o vetor sem exigir a quantidade integral. Um valor zero não distingue por si só um dado legítimo de uma leitura incompleta.
- **Gravações.** Os RIDs 602–604 usam 1413 com o comprimento integral. O RID 605 chama a sobrecarga Int16 de BitConverter.GetBytes (0x0A00025F), produzindo dois bytes. O RID 1412 subtrai um do comprimento em IL_0009–000C. Para o único chamador encontrado, a solicitação é portanto de um byte. A subtração isolada não comprova erro de largura.
- **Confirmação.** Os RIDs 1412 e 1413 descartam o retorno nativo em IL_0014 e IL_0012, mas transmitem a contagem por referência. Os quatro serviços retornam essa contagem. Em todos os 262 pontos, a instrução seguinte é pop. Nenhum desses pontos usa o retorno para confirmar sucesso. Isso não prova falha em todas as gravações, nem exclui conferência independente posterior.

## 5. Recursos, threads e falhas

O catálogo de [importações](../inventario/importacoes.csv) preserva as duas grafias da biblioteca nativa. GetSystemInfo (1420) está declarado sem chamada direta. As estruturas MEMORY_BASIC_INFORMATION e SYSTEM_INFO têm empacotamento 1. A união de processador possui campos com deslocamentos 0, 0 e 2. Assinaturas combinam ponteiros nativos, inteiros de 32 bits e conversões para Int32. O uso de Int64 para valores não demonstra portabilidade integral do editor a processos de 64 bits.

| Evidência CIL | Constatação | Consequência possível |
|---|---|---|
| 1409, IL_0014–0019 | Armazena o identificador retornado sem testar validade no método | Falha percebida apenas em operação posterior |
| 1410, IL_0006–0033 | Testa fechamento, lança exceção local e captura para mostrar mensagem | O chamador não recebe indicação de falha pelo retorno |
| 1408, IL_002E–0033 e IL_0081–008D | Descarta a resposta de consulta, interrompe se não avançar e marca a coleção como lida | Uma coleção parcial pode ser reutilizada |
| 1345 e 1347, IL_001F–00A1 | Mutex protege a montagem da coleção compartilhada. O finally pertence ao enumerador posterior | Uma exceção anterior à liberação pode afetar outras threads |
| 611, IL_0016–003E | Segundo mutex envolve espera de 300 ms e incremento | Serialização do progresso, inclusive na chamada síncrona de jogadores |
| 1341 e 1370, IL_0023–002E | Cancelamento seguido de Thread.Abort se a thread da instância estiver viva | Interrupção durante a utilização de recursos |
| 1394, IL_0006–0123 | O temporizador abre e fecha o leitor no caminho normal sem finally | Uma exceção no ciclo pode impedir o fechamento |

Há 21 locais de abertura no RID 1409 como destino e 21 de fechamento por 1410, nos mesmos métodos. Nenhum desses locais está dentro de um try catalogado. Contagem igual de chamadas não assegura liberação em todos os caminhos. A conferência distingue os quatro finally de descarte de enumeradores dos sete catch de 585, 586, 588–591 e 1410.

### RegularMemoryScan

Os iniciadores 1340, 1341 e 1342 apontam para 1344, 1345 e 1347 por ldftn. Só 1341 tem chamadores diretos, cinco no código e três no caminho inicial (590, 591 e 586). O RID 1344 processa o intervalo com tratamento separado de blocos e parte final. Os RIDs 1345 e 1347 enumeram a coleção compartilhada, comparam sequências de quatro ou oito bytes e mantêm sobreposição entre blocos. Os métodos alternativos 1346 e 1348, com sufixo X, não têm referência direta ou ldftn identificada.

O RID 1408 recebe first e last, mas não carrega ldarg.0. Seu cursor inicial é zero. Apenas regiões cuja proteção compara igual a 4 entram na coleção. O teste de avanço usa o fim da região. A coleção e rangeReaded são estáticos e não incluem uma chave de identidade da sessão. O RID 611 limpa a coleção e redefine o indicador somente ao observar igualdade entre as zonas completadas e o total. Uma recarga interrompida pode deixar estado anterior. O CIL não confirma que esse risco ocorreu durante uma partida.

### IrregularMemoryScan

O construtor 1367 associa o processo e uma coleção de endereços já disponíveis. Os iniciadores 1368–1370 apontam para 1372–1374. Os três trabalhadores publicam progresso por índice e, ao final normal, 100 e uma lista de resultados. O teste em IL_0068–006B só exige quantidade positiva antes da conversão, sem igualdade explícita com 2, 4 ou 8. Não há criação direta do objeto nem chamadas diretas aos três iniciadores identificadas no módulo.

### MemoryFreeze

O construtor 1388 associa Timer.Elapsed a 1394. O getter 1387 copia a coleção interna de memoryRecord para um vetor de MemoryRecords. As sobrecargas 1389–1391 registram Int16, Int32 e Int64. Os valores de DataType são 2, 4 e 8. Os RIDs 1392 e 1393 configuram o intervalo, iniciam e param o temporizador. O callback 1394 percorre os itens e chama 1413 conforme o tipo. Não há conferência da contagem retornada, sincronização explícita da lista ou descarte do Timer identificado nessa classe. A existência dessas rotinas não comprova opção funcional na interface. Não foram encontrados chamadores diretos do construtor ou dos comandos de início e parada.

## 6. Verificação e reprodução

O [extrator](../tools/memoria.py) usa as listagens já versionadas. Na conferência contra a imagem, reaproveita apenas o leitor CIL e dependências da [revisão 30cfda5 do FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools). A seleção de perfil, valores e diferenças é derivada do FMRTE.exe. Não foram importados mapas reconstruídos.

Na raiz, com Python 3.10 ou posterior e sem otimização, o primeiro comando funciona com os catálogos versionados. O segundo reconfere o executável, incluindo constantes, ClassLayout e FieldLayout. Sem --original o extrator preserva layouts.csv.

```sh
python tools/verificar_memoria.py
python tools/memoria.py --original ../FMRTE2008/FMRTE.exe ../FM2008.mapping
python tools/verificar_memoria.py
```

O [verificador](../tools/verificar_memoria.py) interpreta separadamente 28 caminhos de sete seletores e suas rotinas de constantes. Os outros oito ramos, dos métodos 1098 e 1099, foram inspecionados estaticamente sem avaliar o estado do jogo. Os testes cruzam os locais das 725 chamadas com a fase 00.4 e conferem os dados gerados. Nenhum teste executa as APIs de memória do Windows. Não se infere frequência de falhas, alcance por reflexão ou persistência com base em contagens estáticas.
