# Fase 11.1 — Auxiliares aninhados de Common

A [cobertura consolidada](cobertura.csv) associa cada MethodDef a pelo menos uma matriz funcional. A revisão corrige a estimativa inicial de 94 instruções. Na [matriz CIL](../cil/matriz.csv), a coluna bytes mede o código codificado e instrucoes conta operações decodificadas. Os oito métodos somam **94 bytes e 34 instruções**. O construtor 1106 já constava em [Contract](../player/contrato/metodos.csv). Os nove métodos juntos ocupam 115 bytes e 43 instruções.

| Medida sem duplicar RID | Antes | Agora |
|---|---:|---:|
| Definições associadas | 1.413 | 1.421 |
| Corpos CIL associados | 1.367 | 1.375 |
| Instruções nos corpos associados | 76.486 | 76.520 |
| Métodos sem corpo, 40 runtime e 6 PInvoke | 46 | 46 |

O critério é a presença do par RID e token em metodos.csv das fases funcionais. Uma associação não mede execução, profundidade da análise semântica ou cobertura de ramos. A matriz registra as fontes por método. Inventário, arquitetura e desassemblagem geral ficam fora da contagem inicial para evitar cobertura circular.

## Estrutura e instruções

Os três tipos são classes públicas aninhadas em Common (0x0200003E), derivadas de System.Object. Os [nove métodos](metodos.csv) têm assinaturas e tokens completos. As [34 instruções adicionais](instrucoes.csv) estão separadas do [contexto de construção e consumo](contexto.csv). A [listagem original](../cil/listagens/1101.il) preserva os deslocamentos.

| TypeDef | RID | Operação | Bytes | Instruções |
|---|---:|---|---:|---:|
| 0x0200003F | 1102 | Compare por chave | 25 | 7 |
| 0x0200003F | 1103 | Construtor | 7 | 3 |
| 0x02000040 | 1104 | Compare por valor | 25 | 7 |
| 0x02000040 | 1105 | Construtor | 7 | 3 |
| 0x02000041 | 1106 | ValuePair(string key, int32 value), já associado | 21 | 9 |
| 0x02000041 | 1107 / 1108 | Leitura / atribuição de Val | 7 / 8 | 3 / 4 |
| 0x02000041 | 1109 / 1110 | Leitura / atribuição de Key | 7 / 8 | 3 / 4 |

### Comparadores genéricos

SortByKeyComparer e SortByValueComparer declaram TKey (!0) e TValue (!1), com flags zero nos [parâmetros](../inventario/genericos.csv). Ambos implementam IComparer<KeyValuePair<TKey,TValue>> via TypeSpec 0x1B000001. Compare é público, virtual, final e newslot e recebe dois pares por valor. Os construtores só chamam Object::.ctor.

| IL | 1102 | 1104 |
|---|---|---|
| 0000 | Comparer de !0, get_Default | Comparer de !1, get_Default |
| 0005 e 0007 | Endereço de x e get_Key | Endereço de x e get_Value |
| 000C e 000E | Endereço de y e get_Key | Endereço de y e get_Value |
| 0013 e 0018 | Compare virtual e retorno int32 | Compare virtual e retorno int32 |

O retorno preserva o sinal do comparador padrão. Não há inversão, desempate pelo segundo campo, tratamento local de nulos ou escolha explícita de cultura. Para chaves iguais com ponteiros diferentes, 1102 retorna igualdade quando o comparador de chaves assim decide. O editor não estabelece a ordem relativa nesse empate.

### Consumo nas nacionalidades

Os [pontos de referência](referencias.csv) mostram duas instanciações pelo MemberRef 0x0A0001C0 sobre TypeSpec 0x1B000009, que fecha SortByKeyComparer com string e int32. Buscar somente o MethodDef 1103 ocultaria as duas. A chamada de biblioteca Sort recebe o comparador e pode invocar 1102 por interface, conforme os dados.

| Tela | Carga → preenchimento | Seleção durante salvamento |
|---|---|---|
| Comissão técnica | 263/IL_0007 → 240 | 264/IL_0023 grava nationPTR no objeto |
| Pessoa | 422/IL_000E → 399 | 423/IL_0023 chama set_NationPointer |

1. Os dois laços começam em zero e continuam enquanto o índice for menor que TeamsListSize − 1 (IL_004B–0052). Assim, o índice tamanho − 1 fica fora. O RID 987 devolve o tamanho armazenado por 995. Não se conclui que o último elemento seja válido ou sentinela.
2. isTeamANation filtra as equipes. 999 lê o ponteiro na base mais quatro vezes o índice. getClubNameByTeamPTR fornece a chave e getClubPtrByTeamPtr fornece o inteiro. Contains testa o par inteiro antes de Add, permitindo nomes iguais com ponteiros diferentes.
3. IL_0055 cria o comparador e IL_005A chama Sort. A lista é associada a cmbPlayerNation com ValueMember igual a Value e DisplayMember igual a Key. A seleção conserva o ponteiro independentemente da posição alfabética.

Não foi localizada construção de SortByValueComparer, especialização fechada ou chamada direta a 1104 e 1105 na imagem. Classificação estática sem consumidor localizado. Uso externo ou reflexivo não pode ser excluído. Nenhum método foi removido.

### ValuePair e contratos

ValuePair é uma classe própria, separada do KeyValuePair genérico da lista de nações. O RID 1106 chama Object::.ctor, grava o segundo argumento em _value (0x04000439) em IL_0008 e o primeiro em _key (0x0400043A) em IL_000F. Os campos são privados. Val (0x170000E1, int32) e Key (0x170000E2, string) têm acessores públicos simples, sem validação.

270/IL_0031 chama 283. Duas ArrayList recebem sete objetos. O texto vem de Multilang.getString. A lista de situação no elenco usa AddRange antes desses objetos e segue caminho separado.

| Seletor | Chave XML | Texto português | Val | newobj em 283 |
|---|---|---|---:|---|
| Transferência | 9600 | Listado | 1 | IL_008B |
| Transferência | 9601 | Nenhum | 4 | IL_00A2 |
| Transferência | 9602 | Pedido pelo jogador | 8 | IL_00B9 |
| Transferência | 9603 | Não é para vender | 16 | IL_00D1 |
| Empréstimo | 9601 | Nenhum | 0 | IL_00E8 |
| Empréstimo | 9604 | Listado | 2 | IL_00FF |
| Empréstimo | 9605 | Não é para emprestar | 64 | IL_0117 |

Os vínculos usam os nomes Val e Key em IL_0128–015D. Isso evidencia a função dos getters 1107 e 1109 mesmo sem chamadas diretas. Os setters 1108 e 1110 não têm chamadas diretas localizadas. A construção escreve nos campos. O compartilhamento de 9601 não implica igualdade numérica.

Os dois SelectedIndexChanged de 266/IL_072B e IL_0840 conduzem a 284. Com seleções presentes, o método extrai dois Int32 e soma em IL_003A. Com currentC presente, converte para byte e chama set_TransfLoanStatus em IL_004C. A operação é add. As máscaras disjuntas explicam a coincidência com OR nesses pares. O fluxo de [Contract](../player/contrato/README.md) persiste o byte em +39. O evento altera primeiro o objeto.

As [12 somas](estados.csv) coincidem exatamente com os pares reversíveis da [simulação dos 256 bytes](../player/contrato/status.csv) do RID 282. Por exemplo, 1 + 2 resulta em 3. O valor isolado 2 retorna à combinação padrão 4 + 0 na simulação. A mudança do objeto depende dos eventos e a persistência depende de salvar. Essa análise não determina quais bytes ocorrem nas partidas.

## Reprodução

O [auditor](../tools/auditar_common.py) usa a mesma imagem e leitor da [Fase 10](../interface/README.md). Na raiz, com assert habilitado, execute os comandos abaixo.

```sh
python tools/auditar_common.py
python tools/verificar_contrato.py
```

O primeiro compara seis CSV byte a byte. Para regenerar, use --gerar. Para conferir também a imagem, acrescente os diretórios de FMRTE.exe e do leitor, nessa ordem. A execução com a imagem conferiu as 76.520 instruções. As dependências funcionais correspondem ao editor comum às builds. Não houve ensaio WinForms, leitura de partida ou alteração do programa. A classificação de uso é estática e as correções ficam para a modernização.
