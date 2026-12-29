# Fase 11.2 — Cobertura estrutural do FMRTE 2008

A [matriz por token](matriz.csv) reúne 100 tipos e 3.284 membros declarados. As 3.384 linhas preservam a identidade das tabelas CLI. Os 597 acessores já estão entre os métodos. Uma propriedade, seu campo e seus acessores são registros distintos. O token completo evita confundir RIDs iguais de tabelas diferentes.

Fonte primária — [FMRTE.exe](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Para a comparação do CIL foi mantido o [leitor já adotado](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools). A auditoria não altera o executável nem aplica correções.

## Como consultar

1. Localize o token na matriz. titular identifica o tipo declarante ou o tipo externo ao aninhado. O papel é o da classe. Os indicadores de acesso são os declarados, sem ampliar a visibilidade de um membro além do tipo que o contém.
2. Para métodos, consulte assinatura, parâmetros, flags, RVA, implFlags e [matrizes funcionais](../common/cobertura.csv). Para leitura detalhada use o arquivo indicado na [matriz CIL](../cil/matriz.csv). A coluna blob conserva bytes de assinatura quando há blob na tabela. Eventos apontam ao tipo do delegado.
3. Para propriedades e eventos, cruze [pares](pares.csv) e [acessores](acessores.csv). Para campos, [locais](campos.csv) informa método, posição IL e operação. Os campos de uma estrutura nativa podem ser preenchidos sem stfld.

| Tabela | Registros | Resultado das verificações |
|---|---:|---|
| TypeDef | 100 | 91 públicos, seis internos e três privados, incluindo visibilidade aninhada |
| MethodDef | 1.421 | 1.003 públicos, 387 privados, 21 protegidos e dez internos |
| Field | 1.554 | 508 públicos, 513 privados, 521 protected internal e 12 internos |
| Property | 301 | 280 com leitura e escrita e 21 somente leitura |
| Event | 8 | Todos com add e remove públicos |

Foram comparados os dez arquivos produzidos pela reextração de metadados e as 76.520 instruções originais. A verificação inclui os intervalos de Field e MethodDef de cada tipo, 1.280 parâmetros, 5.314 relações do inventário e os vínculos de MethodSemantics. A cobertura é estrutural. Uma assinatura coerente não demonstra o resultado funcional de um método.

## Hierarquia e dependências

[Tipos](tipos.csv) conserva base, interfaces declaradas, titular, função, contagens, destinos internos e externos e componentes cíclicos. O módulo CLI é a única entrada sem base. Foram verificadas 99 relações de herança e 27 de aninhamento, sem ciclos nessas duas hierarquias. Quinze tipos derivam de commonUserControl, LoanContract deriva de Contract e quatro tipos derivam diretamente de Form.

| Grupo | Tipos | Registros com os tipos |
|---|---:|---:|
| Pessoas | 15 | 1.221 |
| Controles | 20 | 1.043 |
| Instituições | 13 | 428 |
| Memória | 27 | 283 |
| Aplicação | 12 | 241 |
| Configuração | 7 | 124 |
| Suporte | 6 | 44 |

As cinco implementações explícitas na tabela InterfaceImpl correspondem a Language e Config com IXmlSerializable, Player com IDisposable e aos dois [comparadores de Common](../common/README.md) com IComparer de KeyValuePair. Essas contagens excluem interfaces herdadas transitivamente.

Os [2.359 vínculos](../arquitetura/dependencias.csv) agrupam evidência por relação e destino. São 914 internos e 1.445 externos, inclusive duas grafias de kernel32.dll para seis [importações](../inventario/importacoes.csv). Não representam 2.359 tipos diferentes. A classificação preserva a grafia original. Os [ciclos](../arquitetura/ciclos.csv) envolvem componentes de 8 e 19 tipos nas chamadas e de 9 e 19 no grafo completo. O verificador de arquitetura reconferiu os quatro grafos e os sete diagramas.

## Campos sem consumo evidente

A soma de 11.661 leituras, 2.549 escritas e duas tomadas de endereço resulta em 14.212 operações sobre FieldDef internos. Os sete acessos adicionais em [acessos CIL](../cil/acessos.csv) são MemberRef externos, duas referências a IntPtr.Zero e cinco a String.Empty.

| Perfil em campos.csv | Campos | Interpretação |
|---|---:|---|
| LE | 1.412 | Leitura e escrita encontradas |
| EA | 1 | frmMain.prevLeftClick tem duas escritas e dois acessos por endereço no RID 138 |
| E | 24 | Somente escritas diretas |
| L | 18 | Somente leituras diretas |
| literal | 69 | Constantes Int32 registradas em Constant |
| suporte enum | 12 | Campo value__ de enumeração |
| layout nativo | 17 | Campos de união ou estruturas da API sem acesso direto |
| sem uso direto | 1 | Players.OffsetPlayerNationPtr |

Os 99 campos sem instrução direta incluem 98 com explicação estrutural. Em [constantes e layout](constantes_layout.csv), os três deslocamentos explícitos da união são 0, 0 e 2. Sobreposição aqui faz parte da representação. Os 18 campos de leitura incluem 15 recipientes components consultados no descarte e BaseAddress, RegionSize e Protect de MEMORY_BASIC_INFORMATION.

**Nacionalidade.** O campo público estático Int16 OffsetPlayerNationPtr (0x040002F3) não aparece por token nem pelo nome nos operandos resolvidos. OffsetNationPtr (0x040002F1) recebe valor em 754, 755 e 756, todos em IL_003E. Player.loadPlayer lê em 747/IL_024A e Player.savePlayer em 749/IL_0122. A semelhança de nomes não autoriza substituir um pelo outro. Uso por reflexão ou por outro programa permanece possível.

**Somente escrita.** O filtro E inclui currentPage, leagueStandings.index, nationsInformation.nIndex, ponteiros de League, Contract, Club e Affiliations, GameSetup.canLoad, offsets de Contracts, Clubs e Teams e 11 offsets de Persons. Nestes últimos há um de relações, dois de nascimento do híbrido e oito de personalidade. O perfil mede operações diretas. Não determina que um recurso inteiro esteja ausente ou que o campo possa ser eliminado.

## Propriedades e eventos

Os 301 getters, 280 setters, oito add e oito remove possuem titular, função, visibilidade e tipo compatíveis. As propriedades somente leitura têm 19 getters públicos, um interno e um privado. Entre os 280 pares graváveis, 270 compartilham pelo menos um campo lido pelo getter e escrito pelo setter. Isso não garante inversão matemática das conversões.

Os outros dez pares acessam o mesmo controle label de clickableLabel e delegam texto, fonte, cores, comportamento de link, alinhamento, área e tamanho automático. Um exemplo é LabelMouseHoverColor nos RIDs 47 e 48, ligado a ActiveLinkColor. São adaptações do controle interno.

Nos oito eventos, cada par lê e grava o mesmo campo de delegado e chama Combine ou Remove. ScanFunctions declara dois eventos. RegularMemoryScan e IrregularMemoryScan declaram três cada. As [715 inscrições da interface](../interface/auditoria/README.md) contam locais de uso, inclusive eventos de bibliotecas externas. A presença de remove no tipo não garante cancelamento de uma inscrição pela aplicação.

## Estruturas que exigem interpretação

A [triagem individual](revisao.csv) separa 79 registros com critérios explícitos, sem atribuir automaticamente defeito a eles.

| Perfil | Quantidade | Evidência |
|---|---:|---|
| runtime | 40 | Dez delegados, quatro métodos cada |
| PInvoke | 6 | Implementação externa por importação |
| ret UI | 17 | Destinos de 18 inscrições da interface |
| ret | 11 | RIDs 4, 5, 6, 88, 139, 592, 593, 612, 629, 1139 e 1151 |
| retorna null | 2 | GetSchema de Language e Config, RIDs 635 e 650 |
| ramo não suportado | 3 | CustomXmlSerializer, RIDs 449, 459 e 472 |

Os RIDs 4–6 fornecem métodos-base vazios. A resolução virtual decide o efeito nas páginas concretas. O RID 629 é um inicializador estático vazio. As rotinas 592 e 593 são callbacks sem ação. O diagnóstico de código incompleto exige seguir o consumidor. O serializador rejeita uma coleção sem Add, Enqueue ou Push em 449/IL_020A, propriedades com parâmetros em 459/IL_0080 e tipos de membro diferentes de campo ou propriedade em 472/IL_0049. São pontos de construção de NotSupportedException em ramos específicos. Não houve referência a NotImplementedException nos corpos examinados.

## Reprodução e limites

Execute na raiz com Python sem otimização.

```sh
python tools/verificar_arquitetura.py
python tools/verificar_cil.py
python tools/auditar_common.py
python tools/auditar_estrutura.py
```

O [auditor](../tools/auditar_estrutura.py) aceita adicionalmente o diretório que contém FMRTE.exe e o diretório do leitor original, nessa ordem. Com ambos, reextrai metadados em pasta temporária, confere a imagem e compara também a tabela de constantes e layout. Acrescente --gerar apenas para regenerar as sete matrizes com a imagem. Sem imagem, utiliza a tabela já extraída.

A auditoria não executou WinForms, chamadas nativas ou partidas das quatro builds. A matriz encerra a reconciliação das definições da imagem identificada. A revisão de todas as operações por caminho, inclusive usos indiretos, pertence às etapas comportamentais. As divergências ficam documentadas para a modernização.
