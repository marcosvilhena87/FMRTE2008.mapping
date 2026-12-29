# Fase 04.10 — Identidade e nomes dos jogadores

**O salvamento de Player usa quatro destinos deslocados em 236 bytes no jogador-técnico.** O RID 747 reconhece o tipo 1 e lê a identidade pela base de pessoa. O RID 749 usa os deslocamentos do jogador comum para todos. O caminho separado de Coach mantém os endereços de leitura e escrita. A assimetria aparece nos quatro perfis do editor e foi reproduzida em memória sintética.

## 1. Evidência e escopo

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A comparação nativa usa o fm.exe fornecido pelo usuário, arquivo 8.0.2.52395, SHA-256 `157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d`. Nenhum executável foi incluído. Não houve edição de partidas ou execução de WinForms.

* [163 métodos](metodos.csv) e [12.763 instruções CIL](cil.csv) conferidos contra o editor. Cada par RID e IL identifica instrução, bloco, operando, símbolo, região protegida e sucessores finais. [Referências](referencias.csv) localiza os usos de nomes, IDs, nacionalidade e chamadas de savePlayer.
* [Auditoria direta](auditoria.csv) discrimina 68 leituras e 48 escritas potenciais de quatro bytes. Por build são 10 operações via Player comum, 10 via Player híbrido e 9 via Coach híbrido. Inclui leituras temporárias. São rotas alternativas, não chamadas observadas numa única sessão.
* [Cadeias de nomes](cadeias.csv) registra separadamente 108 etapas de carga, recarga e pesquisa específica. Os três passos por nome dependem de ponteiro não nulo. A quantidade de blocos de texto varia. [Perfis](perfis.csv) identifica os inicializadores e marcadores.

## 2. Bases e identidade

D(x) é a leitura Int32 do RID 599. O índice i localiza uma entrada de quatro bytes. 780 devolve P = D(lista de jogadores + 4×i). 781 devolve P + 236. 772 e 773 fazem as buscas inversas, respectivamente. 1183 lê a entrada da lista de pessoas. 1177 discrimina o subtipo pelo marcador. O índice, o ID do registro, o endereço do jogador, o endereço da pessoa e o endereço do nome têm significados diferentes, apesar da representação Int32.

| Campo de Player | Token | Acessores | Jogador R/W | Híbrido via Player R/W | Híbrido via Coach R/W |
|---|---|---|---|---|---|
| playerID | 0x040002DE | 723–724 | +256 / — | +20 / — | +20 / — |
| firstNamePointer | 0x040002D5 | 725–726 | +280 / +280 | +44 / +280 | +44 / +44 |
| secondNamePointer | 0x040002D6 | 727–728 | +284 / +284 | +48 / +284 | +48 / +48 |
| commonNamePointer | 0x040002D7 | 729–730 | +288 / +288 | +52 / +288 | +52 / +52 |
| nationPointer | 0x040002D8 | 731–732 | +316 / +316 | +80 / +316 | +80 / +80 |

Os tokens identificam os campos gerenciados de Player. Os valores da última coluna são os acessos equivalentes de Coach. Cada delta usa o ponteiro recebido naquela rota. Os campos pointer e nationID são 0x040002D9 e DA. As strings firsName, secondName e commonName são DB–DD, acessadas por 735–740. A grafia FirsName é original.

* 747/007C lê +256 para ambos. Em IL_01BE o híbrido substitui o valor pelo de +20. No comum, IL_023E volta a ler +256, armazena o ID em nationPointer e o substitui em IL_0250 pelo ponteiro de +316. O temporário não é a nacionalidade final.
* 759 usa +256 e 1182 usa +20. O ID exibido por 422/0388 vem de 723. O setter 724 não tem chamador direto identificado. Nenhuma das quatro escritas finais altera o ID. NationID não é alimentado pela carga de Player e não é persistido em 749.
* Os construtores 744–746 convergem em 747. A carga reduzida pula componentes, mas ainda alcança IL_01AD. 761–763 devolvem zero se a lista de jogadores não estiver inicializada. O híbrido acessa diretamente os campos de Persons.
* 749/00E6, 00FE, 0116 e 012E gravam os quatro ponteiros sem testar type. O híbrido mantém os campos lidos intactos na simulação e escreve em outras posições. O conteúdo nativo dessas posições não foi identificado. O +48 do híbrido também é interpretado em 747 como raiz de lesões e suspensões, antes do ramo de identidade. Ver [Fase 04.9](../lesoes/README.md).
* 1232/0252–029A e 1233/004B–0093 usam consistentemente os offsets de pessoa. A tela de jogador-técnico em 422 cria Player via 746, portanto a simetria de Coach não protege essa tela.

## 3. Comparação nativa

| Build | Players | Persons | Teams | Marcador de jogador | Marcador híbrido |
|---|---:|---:|---:|---:|---:|
| 44497 | 756 | 1173 | 993 | 22427308 | 22721572 |
| 48774 | 755 | 1172 | 994 | 22585628 | 22882132 |
| 52395 | 754 | 1171 | 992 | 22721556 | 22977756 |
| 52512 | 754 | 1170 | 991 | 22721556 | 22977772 |

Na [amostra 52395](nativo.csv), os descritores RTTI de base virtual PERSON indicam os deslocamentos (0, 4, 4). As instruções em 0x00CBA025, 0x00D2A785 e 0x00CE5AE1 instalam as tabelas de bases virtuais em +4. A segunda entrada dessas tabelas permite calcular a posição de PERSON no objeto completo.

| Classe | Tabela virtual reconhecida | Posição dessa tabela | Base PERSON |
|---|---|---:|---:|
| ACTUAL_PLAYER | 0x015AB414 | 0 | 4 + 232 = 236 |
| ACTUAL_PLAYER_AND_NON_PLAYER | 0x015E9CDC | 292 | 4 + 288 = 292 |
| ACTUAL_NON_PLAYER | 0x015B06E4 | 52 | 4 + 48 = 52 |

O marcador de jogador corresponde ao começo do objeto. O marcador híbrido identifica a tabela do subobjeto na posição 292, coincidente com PERSON. O ponteiro da lista de pessoas já está ajustado quando aponta para essa tabela. Somar novamente 236 não decorre da hierarquia híbrida. Para o jogador comum, 236 + 20, 44, 48, 52 e 80 reproduzem os cinco deslocamentos do editor.

O RTTI confirma PERSON_FIRST_NAME, PERSON_SECOND_NAME e PERSON_COMMON_NAME com base PERSON_NAME a deslocamento zero. Isso sustenta a distinção entre categorias. Não demonstra a unicidade dos nomes, um catálogo global completo ou a semântica de cada byte interno. Os demais três executáveis não foram comparados nativamente.

## 4. Registros compartilhados e codificação

Para cada referência N, 747/0267, 027E e 0295 e 748/000D, 0024 e 003B chamam 771 com N + 36. Quando o argumento é 36, o retorno é vazio. Nos demais casos o texto começa em D(D(N + 36) + 8). Os RIDs 770 e 771 não validam separadamente os dois ponteiros intermediários. O RID 769 também testa o nome comum nulo.

A pesquisa percorre os jogadores e reutiliza referências de nome já presentes. Dois jogadores podem apontar para o mesmo registro. Substituir N em um deles não reescreve a cadeia de caracteres compartilhada. Não há alocação de novo nome, alteração literal do registro ou deduplicação explícita nos RIDs 777–779. O catálogo oferecido é limitado aos resultados da varredura.

**Leitor 594.** Abre o processo, lê blocos de 32 bytes por 1411, mantém entre blocos o estado do byte anterior e para no segundo zero consecutivo. O primeiro zero já entrou na lista. Decodifica por Encoding.Unicode, UTF-16LE. Não exige alinhamento de dois bytes, não limita o total de blocos e não verifica a quantidade recebida. O teste modela o comportamento de substituição de sequências incompletas. Não representa uma execução do CLR original.

| Amostra sintética | Resultado do modelo |
|---|---|
| João, José, Dvořák, Łukasz | Texto preservado |
| AĀna | A, por dois zeros contíguos entre unidades |
| Иван ou 李 | Caractere de substituição adicional no fim |
| Referência nula | 771 retorna vazio antes da leitura |
| Buffer não nulo com texto vazio | Primeiro zero isolado chega ao decodificador |

**Comparador 595.** Solicita duas vezes o comprimento da consulta em unidades UTF-16. Monta uma lista com dois zeros adicionais, mas decodifica o buffer original em IL_0073–0074. Constrói Regex com o limite de palavra `\b` e a consulta sem escape, opção IgnoreCase. Assim a busca considera apenas o trecho inicial lido e aceita metacaracteres. Não há normalização explícita de acentos. A construção da expressão precede CloseHandle e uma exceção pode impedir esse fechamento. A busca de nomes e a leitura integral podem discordar.

## 5. Pesquisa, seleção e nacionalidade

* Na pesquisa de entidade, 774 retorna o primeiro ID correspondente. 775 retorna índices, 776 retorna ponteiros de jogador. 764 testa um termo contra os três campos. Para vários termos compara o primeiro com o primeiro nome e concatena os restantes sem espaços para o sobrenome. Também testa a consulta completa no nome comum. Assim “João da Silva” pode ser comparado com “daSilva”. Os laços usam i menor que tamanho menos um. Não foi comprovado se a última entrada é sentinela.
* No diálogo, 484 exige carga concluída. Se Int32.TryParse tiver sucesso usa 486, que não executa pesquisa nos modos 1–3. Texto segue 485 → 491. Para nomes, os pares carregam ponteiro como chave e texto como valor. 495 devolve a chave da linha selecionada, ou cancela sem seleção.
* Os [eventos](eventos.csv) de 397 chamam os três botões abaixo. Só DialogResult.OK chega aos setters em IL_004C. A recarga 748 em IL_0057 atualiza as três strings locais e o controle alterado recebe o texto. Cancelar não substitui a referência. Os quatro textos de ID e nomes são somente leitura em 397/0500, 2AF3, 2C28 e 2D5D. Os três diálogos compartilham a chave searchFirstName, de texto genérico nos [dois idiomas](idiomas.csv).

| Campo | Botão | Modo | Pesquisa | Teste | Texto | Ponteiro | Setter |
|---|---:|---:|---:|---:|---:|---:|---:|
| Primeiro nome | 416 | 1 | 777 | 765 | 760 | 761 | 726 |
| Sobrenome | 417 | 2 | 778 | 766 | 768 | 762 | 728 |
| Nome comum | 418 | 3 | 779 | 767 | 769 | 763 | 730 |

**País.** 399 percorre Teams até tamanho menos um, filtra seleções por 1004, resolve equipe via 999, nome via 1001 e referência via 1000. Evita pares idênticos, ordena por chave e liga Key à exibição e Value ao valor. O rótulo l123 menciona ID, mas o valor selecionado é um ponteiro. 422/00A9 seleciona o valor de 731 e 423/0023 chama 732 se houver seleção. A segunda nacionalidade é uma relação distinta, tratada na [Fase 04.8](../relacoes/README.md).

## 6. Clonagem e falhas de gravação

1083 guarda currentP e 1084 usa o modo 4, que pode devolver uma pessoa da comissão. 773 procura um jogador pelo ponteiro ajustado e devolve −1 se não encontrar. 1084/004F chama 769 sem testar esse resultado. Em 1085 o local 2 representa o destino e o local 3 reutiliza currentP. IL_004F redireciona o ponteiro do objeto de trabalho ao destino. As três opções são inicialmente desmarcadas em 1081.

| Índice marcado | Grupo | Efeito em 1085 |
|---:|---|---|
| 0 | Primeiro nome e sobrenome | IL_0174 e 0180 recuperam os ponteiros do destino |
| 1 | Nome comum | IL_0191 recupera o ponteiro do destino |
| 2 | Nacionalidade | IL_01A2 e 01AE recuperam NationID e NationPointer do destino |

Desmarcado usa o valor atual do objeto de trabalho. Não se copia um novo registro de nome. O objeto compartilhado pode conservar dados do último destino em uma segunda operação sem recarga com outras opções. O ID do jogador não é escrito. O salvamento de 1085/0304 usa o mesmo 749 que 423/0156 e as ações 20, 1144–1146.

A gravação geral também passa pelos componentes presentes, inclusive posições e contratos. Um clique de salvamento pode regravar quatro ponteiros sem edição explícita. 603 repassa a contagem de 1413 e 749 a descarta com pop. Uma falha sem exceção pode alterar somente parte da identidade. Não há restauração ou releitura nesses trechos.

## 7. Reprodução

Na raiz, com as árvores originais e a amostra identificada acima, execute o [extrator](../../tools/identidade.py) e o [verificador](../../tools/verificar_identidade.py).

```sh
python tools/identidade.py --original /caminho/FMRTE2008 /caminho/FM2008.mapping --fm /caminho/fm.exe
python tools/verificar_identidade.py
```

O primeiro comando confere a imagem, os XML, o literal da expressão regular e o RTTI. O segundo funciona também sem executáveis. Regenera os CSV do editor e interpreta os trechos de identidade de 747–749, 761–763 e 771 em memória artificial. Exercita oito rotas via Player, 32 falhas individuais, 11 amostras de texto e as oito configurações dos três grupos em dois destinos. Texto e clonagem são modelos dos trechos documentados. Também reproduz quatro ciclos dos trechos de Coach 1232 e 1233. A execução em partida, a persistência e o conteúdo dos destinos deslocados continuam sem homologação. Nenhuma divergência foi corrigida.
