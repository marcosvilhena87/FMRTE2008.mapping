# Fase 04.5 — Preferred Moves

**PlayerInfo preserva 64 bits. A tela representa 48.** O leitor de tela percorre todos os bits, mas só há itens de índice 0 a 47. Se um bit superior estiver ativo, o RID 16 tenta marcar um índice inexistente. O caminho de salvamento da tela, quando alcançado, reconstrói os oito bytes com os dois últimos zerados. A ocorrência de uma falha ao abrir não implica que a gravação tenha ocorrido.

## Fontes e rastreabilidade

Imagem [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os rótulos foram extraídos dos XML da distribuição e verificados pelos identificadores de blob. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados apenas o leitor CIL e suas dependências. Nenhum comportamento original foi corrigido.

| Evidência | Conteúdo |
|---|---|
| [Métodos](metodos.csv) e [CIL](cil.csv) | 60 métodos e 6.478 instruções. Cada par RID decimal e IL hexadecimal referencia opcode, operando, símbolo, bloco, regiões try e sucessores no fim do bloco |
| [Chamadas](chamadas.csv) e [eventos](eventos.csv) | 499 referências internas no recorte e 11 inscrições de clique do formulário |
| [Catálogo binário](bits.csv) | Todos os 64 bits, máscara hexadecimal, Int64 assinado, bytes em ordem de memória, chave, tradução e locais de inserção no RID 17 |
| [Auditoria](auditoria.csv) | 512 linhas para quatro builds, dois layouts e 64 bits. Cada linha identifica o byte no objeto e as chamadas de oito bytes em 715 e 716 |
| [Presets](presets.csv) e [pares](combinacoes.csv) | Constantes literais, bits, chaves, interseções e uniões dos 36 pares de presets distintos |
| [Textos originais](idiomas.csv) e [revisão](revisao.csv) | Chaves de interface e revisão semântica individual dos 48 itens |

O controle FM_Editor.UserControls.playersPrefMoves, TypeDef 0x02000003, compreende os RIDs 8–30, com 1.532 instruções. As demais pertencem a rotas de integração já parcialmente cobertas nas fases anteriores. As listagens completas ficam em [cil/listagens](../../cil/listagens). O catálogo usa índices iniciados em zero.

## 1. Da árvore à seleção

1. O RID 110 insere playerStaffPrefMoves em IL_0519 e playersPrefMoves em IL_08AD. Em 116 os casos usam 125 em IL_03B9 com modo 2 e IL_03E1 com modo 0. O caso híbrido registra playersPrefMoves em currentPage. O Name do nó continua distinto, conforme a [Fase 03](../../pesquisa/README.md).
2. O RID 125 cria o controle, atribui personType em IL_0084 e chama load virtual em IL_008B. O RID 19 chama 18 e depois 14. O RID 17 limpa a lista e adiciona, em ordem, 48 itens com as chaves 4000–4047. A numeração é determinada pela ordem de inserção. A chave 0017 identifica a página.
3. No modo zero, 19/IL_0028 chama 780 e IL_002D constrói Player por 744. Para modo diferente de zero, IL_0040 chama 1183 e IL_0046 usa 746 com tipo 1. O fluxo da árvore corresponde ao jogador-técnico. Não há página equivalente identificada para técnico comum ou treinador humano.
4. O RID 19 chega a currentP.Information, chama 674 em IL_005C e 16 em IL_0061. Não há vinculação automática de cada movimento a uma propriedade distinta. As 48 caixas representam um único Int64.
5. O RID 131 despacha o salvamento do controle. Em 20, IL_000C chama 15, IL_0011 atribui a máscara por 675 e IL_001C chama 749. A alteração de uma caixa ou o clique em uma predefinição não executa sozinho essa gravação.

## 2. Estrutura binária e conversores

A propriedade PrefMoves tem token 0x1700004B e o campo privado prefMoves, 0x040002D3. Os únicos métodos da imagem com acesso direto a esse campo são 674, 675, 715 e 716. Os dois acessores copiam o Int64 sem escala, arredondamento ou interpretação dos bits.

| Bytes a partir do início de PrefMoves | Bits | Chaves | Representação |
|---|---|---|---|
| 0 | 0–7 | 4000–4007 | Oito itens |
| 1 | 8–15 | 4008–4015 | Oito itens |
| 2 | 16–23 | 4016–4023 | Oito itens |
| 3 | 24–31 | 4024–4031 | Oito itens |
| 4 | 32–39 | 4032–4039 | Oito itens |
| 5 | 40–47 | 4040–4047 | Oito itens |
| 6 | 48–55 | Nenhuma | Sem controles |
| 7 | 56–63 | Nenhuma | Inclui o sinal do Int64 |

Para o bit i, a máscara é 1 deslocado i posições à esquerda. O índice do byte é a divisão inteira por 8 e o peso dentro do byte é 2 elevado ao resto dessa divisão. O modelo usa a ordem little-endian do ambiente Windows analisado. O bit 63 isolado representa −9223372036854775808 como Int64. A interpretação assinada não elimina esse bit.

**Leitura para a tela.** 16/IL_0001 chama BitConverter.GetBytes. IL_0008 constrói BitArray. O laço consulta get_Item em IL_0014 e, somente para bits ativos, chama SetItemCheckState em IL_0023. O limite vem de BitArray.Length em IL_002E. A rotina não desmarca zeros. A limpeza inicial acontece separadamente no RID 19.

**Empacotamento.** Em 15/IL_0010–0013, o tamanho do vetor booleano é a quantidade de itens mais 16. O primeiro laço copia GetItemChecked. O segundo preenche o restante com false em IL_0058–0059. Em IL_0065 cria BitArray, em IL_006D chama 21 e em IL_0073 usa BitConverter.ToInt64 a partir de zero.

**Limite do conversor 21.** O método calcula o tamanho em bytes arredondado para cima. Acumula pesos de 1 a 128 e só escreve em IL_004A quando completa oito bits. Não descarrega o último acumulador parcial. Por exemplo, nove bits ativos produzem FF 00 no modelo. A chamada real de 15 fornece exatamente 64 bits. Esse defeito latente não explica a perda dos bits superiores, que já foram zerados por 15.

## 3. Os 16 bits sem representação

| Caminho | Resultado para os bits 48–63 |
|---|---|
| 715 → 674 → 716, sem reatribuição | Preserva os oito bytes quando as operações de memória têm sucesso |
| 16 com bits superiores zerados | Percorre os 64 índices e só tenta marcar itens existentes |
| 16 com um bit superior ativo | Tenta marcar o primeiro índice ativo maior ou igual a 48. A simulação detecta acesso fora da lista |
| 15 → 675 → 716, se executado | Produz zeros nos bytes 6 e 7 |

Exemplo com bits 0, 47 e 48 ativos. A máscara 0x0001800000000001 ocupa os bytes 01 00 00 00 00 80 01 00. O RID 16 marca 0 e 47 antes de tentar 48. Se a seleção parcial for fornecida ao RID 15, resulta 0x0000800000000001. O RID 16 e o carregamento 19 não têm captura local. A reação final do Windows Forms não foi observada.

Não há itens 4048 ou 4049 nos XML analisados. 4050 e 4051 são textos auxiliares, enquanto 4052–4055 nomeiam ações e grupos. Não há evidência no editor de 16 movimentos adicionais, de reserva obrigatória ou de que esses bits estejam sempre zerados no jogo. A única conclusão sobre seu significado é a ausência de representação individual nesta interface.

## 4. Seleção coletiva, combinações e presets

Os botões 11 e 12 chamam 13 e 14. Ambos percorrem o total de itens e chamam SetItemCheckState em IL_000C, com 1 ou 0. Selecionar tudo resulta em 0x0000FFFFFFFFFFFF, equivalente a 281474976710655. Limpar resulta em zero. O primeiro não equivale ao Int64 −1, cuja representação contém 64 bits ativos.

Os nove handlers chamam 16 sem limpar a lista. Para bits visíveis, o comportamento equivale à união binária da seleção anterior com a máscara literal. Repetir o mesmo botão não desfaz a seleção. Os RIDs 24, 26, 27 e 30 estendem uma constante Int32 positiva por conv.i8. Os demais usam ldc.i8.

| RID | Texto original do botão | Máscara hexadecimal | Bits ativos |
|---|---|---|---|
| 22 | Iker Casillas | 0x0000020000000000 | 41 |
| 23 | Daniel Alves | 0x0000800000000022 | 1 5 47 |
| 24 | Ricardo Carvalho | 0x0000000000008000 | 15 |
| 25 | John Terry | 0x0000002000004000 | 14 37 |
| 26 | Fàbregas | 0x0000000000500080 | 7 20 22 |
| 27 | Kaká | 0x0000000008000584 | 2 7 8 10 27 |
| 28 | Cristiano Ronaldo | 0x0000200800000200 | 9 35 45 |
| 29 | Messi | 0x0000400000301088 | 3 7 12 20 21 46 |
| 30 | Wayne Rooney | 0x00000000002A0200 | 9 17 19 21 |

Os 512 subconjuntos dos nove presets, incluindo nenhum botão, geraram 512 máscaras distintas no modelo. A união de todos cobre 23 movimentos e vale 0x0000E228087AD7AE. Dos 36 pares, cinco têm sobreposição. Fàbregas e Messi compartilham os bits 7 e 20. A união deles contém sete movimentos.

Os 1.128 pares de movimentos visíveis foram aceitos pelo modelo. Isso inclui os bits 37 e 38, que expressam comportamentos opostos em inglês. Não foi encontrado filtro de exclusividade no editor. Essa constatação não estabelece como o motor do jogo resolve combinações contraditórias. Existem 2 elevado a 48 máscaras visíveis possíveis. O teste de pares não percorreu esse universo completo.

## 5. Auditoria de memória e efeitos indiretos

P é o ponteiro entregue a PlayerInfo. Os intervalos incluem o último byte. O híbrido usa o ponteiro de Persons. A diferença de 292 bytes entre os deslocamentos não deve ser aplicada novamente ao ponteiro.

| Build | Inicializador comum | Intervalo comum | Inicializador híbrido | Intervalo híbrido |
|---|---:|---:|---:|---:|
| 8.0 · 44497 | 756 | +208 a +215 | 1173 | −84 a −77 |
| 8.0.1 · 48774 | 755 | +208 a +215 | 1172 | −84 a −77 |
| 8.0.2 · 52395 | 754 | +208 a +215 | 1171 | −84 a −77 |
| 8.0.2 · 52512 | 754 | +208 a +215 | 1170 | −84 a −77 |

| Layout | Token de offset | Inicialização | Leitura 715 → 601 | Escrita 716 → 602 |
|---|---|---|---|---|
| Jogador | 0x04000307 | IL_00B6 | IL_02DA | IL_03C7 |
| Jogador-técnico | 0x0400051C | IL_0120 | IL_0117 | IL_016E |

601 solicita oito bytes por 1411 e decodifica ToInt64. 602 usa GetBytes e 1413 envia o comprimento integral. O retorno em 716 é descartado com pop. Os 512 registros da auditoria representam bits dentro de oito combinações de layout e versão, sem supor que existam 512 chamadas independentes ao processo.

**Dois efeitos fora da página merecem atenção.**

- 749 chama 716 para Information e também pode chamar 845 para Positions. Salvar movimentos pode acionar a [inversão de MAC/MAD](../posicoes/README.md). No sentido inverso, salvar dados pessoais ou executar operações coletivas pode reenviar PrefMoves sem passar pelo empacotamento de 15. O valor carregado pode ser antigo, mas o caminho direto mantém sua largura.
- Em 1085/IL_00A9–00C4 a clonagem reutiliza Information e redireciona seu ponteiro. Nenhum dos [15 grupos](../clonagem.csv) seleciona PrefMoves individualmente. O método não chama 675 nem acessa o campo privado. Ao alcançar 749 → 716, pode enviar ao destino a máscara presente no objeto de trabalho, inclusive bits altos. O efeito concreto depende do estado da sessão e do sucesso das gravações.

## 6. Revisão das traduções

A [revisão das 48 chaves](revisao.csv) é uma análise editorial separada dos XML. Classifiquei 36 equivalências, cinco mudanças de sentido, cinco diferenças de nuance e dois problemas de grafia. Essas classificações não substituem as descrições originais nem demonstram a implementação do jogo.

| Chave | Diferença relevante |
|---|---|
| 4004 | O inglês descreve deslocamento entre defensores. O português descreve troca de flancos |
| 4007 | O inglês indica passes decisivos. O português sugere desmarcações |
| 4027 | Passar a bola pelo adversário durante o drible aparece como desarmar adversários |
| 4037 e 4038 | Entrar ou não no desarme foi traduzido como cair ou não ao contato |

Os presets usam bits, portanto mudar o idioma não muda a máscara. O texto pode alterar a interpretação do usuário. O bit 27, por exemplo, integra o preset Kaká. O bit 37 integra John Terry.

## 7. Reprodução e limites

Na raiz do repositório, com Python 3 sem otimização.

```sh
python tools/verificar_movimentos.py
python tools/movimentos.py --original /pasta/do/FMRTE2008 /pasta/do/FM2008.mapping
```

O [extrator](../../tools/movimentos.py) confere SHA-256, IL, opcodes, operandos e identificadores dos XML com --original. Sem os arquivos externos, reutiliza as listagens e idiomas versionados. O [verificador](../../tools/verificar_movimentos.py) regenera as tabelas, compara os arquivos e verifica a cobertura das chaves da revisão manual. Reutiliza os interpretadores parciais de Player e PlayerInfo. Controles e memória são simulados.

A verificação cobre 512 percursos diretos com bits isolados, 384 percursos visíveis com reatribuição, 128 máscaras isoladas ou mistas na interface, os 1.128 pares de movimentos, os 512 subconjuntos de presets e nove comprimentos do conversor de bytes. Os testes de bits altos distinguem a falha de índice da chamada independente ao empacotador. Permanecem pendentes a existência de máscaras altas em partidas reais, a reação da interface a esses índices, o tratamento de combinações pelo jogo e a persistência após recarga nas quatro builds.
