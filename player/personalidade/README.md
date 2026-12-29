# Fase 04.4 — Personality

**Os oito atributos usam os mesmos oito bytes relativos em Player e Coach.** As quatro builds mantêm os deslocamentos de +28 a +35. Os dois caminhos de jogador-técnico usam a mesma regra de resolução. A diferença mais relevante está na clonagem. Ao marcar Personalidade na lista de exclusão, o editor substitui a referência do objeto de trabalho pela do destino. Uma segunda operação sem recarregar a origem pode reutilizar valores do destino anterior.

## 1. Fontes e cobertura

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

| Evidência | Conteúdo |
|---|---|
| [Índice](metodos.csv) | 89 métodos, assinaturas, tokens e indicação da listagem de origem |
| [Núcleo](nucleo.csv) e [telas](telas.csv) | 7.552 e 6.976 instruções, total de 14.528. A segunda tabela contém os inicializadores 238 e 397 |
| [Mapa dos campos](mapa.csv) | Propriedades, acessores, campos, tokens de offset, IL de carga e gravação |
| [Auditoria](auditoria.csv) | 160 combinações de atributo, build e rota. A classe diferencia os dois caminhos híbridos |
| [Rotas](rotas.csv) e [chamadas](chamadas.csv) | Referências diretas selecionadas na imagem e destinos internos do recorte |
| [Vínculos](vinculos.csv) e [idiomas](idiomas.csv) | Os 16 vínculos, 48 inscrições de eventos, textos e chaves de clonagem |

Para reproduzir uma referência, localizar o RID decimal no índice e filtrar a tabela indicada pelo par RID e IL hexadecimal. A linha preserva bloco, opcode, operando, símbolo resolvido, regiões try e sucessores no fim do bloco. As [listagens](../../cil/listagens) e [cláusulas](../../cil/excecoes.csv) completam a consulta. Este recorte reutiliza métodos de fases anteriores.

## 2. Estrutura e operações

FMRTE.GameClasses.Personality, TypeDef 0x0200002D, é uma classe pública derivada de System.Object. São nove campos privados, nove propriedades, 21 métodos e 186 instruções. Pointer é Int32 e usa os RIDs 654 e 655. Os oito valores são UInt8. O construtor 653 recebe a base B e chama 672 em IL_0008. O RID 672 armazena B em _Pointer e lê os bytes a partir do argumento. O RID 673 usa o _Pointer atual. Portanto, trocar Pointer muda o destino das próximas gravações sem recarregar os oito valores.

| Atributo | Propriedade original | Get / set | Ler e gravar | IL da leitura em 672 | IL da gravação em 673 |
|---|---|---|---:|---|---|
| Adaptabilidade | Adaptability | 656 / 657 | +28 | IL_000F | IL_0012 |
| Ambição | Ambition | 658 / 659 | +29 | IL_0021 | IL_002A |
| Lealdade | Loyalty | 660 / 661 | +30 | IL_0045 | IL_005A |
| Pressão | Pressure | 662 / 663 | +31 | IL_0057 | IL_0072 |
| Profissionalismo | Professional | 664 / 665 | +32 | IL_0069 | IL_008A |
| Espírito esportivo | Sportmanship | 666 / 667 | +33 | IL_007B | IL_00A2 |
| Temperamento | Temperament | 668 / 669 | +34 | IL_008D | IL_00BA |
| Controvérsia | Controversy | 670 / 671 | +35 | IL_0033 | IL_0042 |

A tabela está em ordem física. O terceiro acesso executado é Controversy em +35. Em seguida a rotina retorna a +30. A comparação por token e campo privado mostra que a ordem de execução não troca valores. As oito leituras usam 597. As oito gravações usam 605, que solicita um byte via 1412, conforme a [Fase 02](../../memoria/README.md). Cada chamada é seguida de pop. Não há verificação de contagem, releitura, seleção de campos modificados ou reversão em 673.

## 3. Resolução e compartilhamento

P é o ponteiro entregue à entidade. D(x) é o Int32 lido por 599 em x. Primeiro resolve-se B pela tabela. Em seguida lê-se um byte em B mais o deslocamento da seção 2. Os números são decimais. A coincidência dos números +28 a +35 com os de Positions não estabelece compartilhamento de endereço. A [base das posições](../posicoes/README.md) é resolvida por outra indireção.

| Pessoa | Classe | Origem de P | Base B | Caminho de carga | Gravação |
|---|---|---|---|---|---|
| Jogador | Player | 780 | D(P + 440) | 747 → 786 → 653 | 749 → 673 |
| Técnico | Coach | 1183, subtipo 0 | D(P + 204) | 1232 → 1178 → 653 | 1233 → 673 |
| Jogador-técnico | Player | 1183, tipo 1 | D(P + 204) | 747 → 1178 → 653 | 749 → 673 |
| Jogador-técnico | Coach | 1183, subtipo 1 | D(P + 204) | 1232 → 1178 → 653 | 1233 → 673 |
| Treinador humano | Coach | 1183, subtipo 2 | D(P + 204) | 1232 → 1178 → 653 | 1233 → 673 |

**Player.** A carga parcial pula Personality. Na completa, 747/IL_00B7 separa o tipo 1. O híbrido chama 1178 em IL_00BB e cria o componente em IL_00C0. O caminho comum chama 786 em IL_00CE e cria o componente em IL_00D3. O método 782 também resolve a personalidade pelo índice da lista de jogadores, mas não há chamada direta ou delegado encontrado para ele.

**Coach.** O switch 1232/IL_0011 encaminha os subtipos 0, 1 e 2 a IL_009A, IL_0027 e IL_0136. Os dois primeiros saltam para IL_0214. O humano anula Relations em IL_020F e prossegue para a mesma sequência. O caminho padrão também converge. A chamada a 1178 em IL_0216 precede a criação em IL_021B e a atribuição em IL_0220. A ausência de relações do humano não impede a criação da personalidade.

**Identidade do objeto.** Player.Personality (0x040002E2) e Coach.Personality (0x04000563) são referências distintas. Se P for o mesmo e a memória permanecer estável, os dois caminhos híbridos resolvem a mesma B. Cada construção cria sua própria cópia gerenciada. Se duas cópias forem mantidas, salvar a mais antiga pode sobrescrever alterações da outra, pois os oito bytes são enviados em conjunto. Isso é um risco condicional. Não se comprovou simultaneidade de telas em partida.

A diferença de 236 entre os deslocamentos 440 e 204 não autoriza ajustar P novamente. A igualdade numérica de dois ponteiros de uma partida deve ser observada separadamente. Os offsets dos oito bytes são estáticos de Players, inclusive quando 1178 fornece B. Assim, a carga dos offsets de Players é uma dependência também do caminho de Coach.

### Comparação das quatro builds

| Build | Inicializador Players | Inicializador Persons | Jogador | Demais rotas | Pares verificados |
|---|---:|---:|---:|---:|---:|
| 8.0 · 44497 | 756 | 1173 | +440 | +204 | 40 |
| 8.0.1 · 48774 | 755 | 1172 | +440 | +204 | 40 |
| 8.0.2 · 52395 | 754 | 1171 | +440 | +204 | 40 |
| 8.0.2 · 52512 | 754 | 1170 | +440 | +204 | 40 |

Foram comparados os literais dos inicializadores selecionados por 758 e 1175, inclusive o IL das atribuições. As quatro categorias de pessoa geram 128 combinações com os oito atributos e quatro builds. O segundo caminho híbrido acrescenta 32. Não houve divergência de offset, largura ou destino nos 160 pares. Os marcadores usados antes da resolução de P variam conforme a [Fase 03](../../pesquisa/README.md). Isso impede concluir que os perfis sejam intercambiáveis.

## 4. Interface, conversores e gravações indiretas

Os inicializadores 238 e 397 registram as caixas txtPer... no grupo grpPlayerPersonality. O RID 261 ou 420 aplica a chave 3018 e chama 114. Os dois formulários associam a propriedade Text às mesmas oito propriedades, com formatação desativada e DataSourceUpdateMode 1, OnPropertyChanged. O texto original Sportmanship aparece também no XML português, chave l129. A grafia foi mantida para preservar as referências.

| Etapa | Pessoa em Player | Pessoa em Coach |
|---|---|---|
| Construção | 422/IL_002E ou IL_0047 | 263/IL_0027 |
| Fonte do vínculo | currentP.Personality | currentS.Personality |
| Enter, Leave, Validated | 401, 406, 407 | 242, 247, 248 |
| Gravação da tela | 423/IL_0156 → 749 | 264/IL_006E → 1233 |
| Chamada do componente | 749/IL_0070 → 673 | 1233/IL_0021 → 673 |
| Descarte da referência | 743/IL_0009 e 421/IL_003D | 262/IL_001A |

Os getters e setters são operações diretas sobre bytes. Não há divisão, multiplicação, arredondamento ou chamada ao multiplicador 648. O domínio representável é 0–255. A tela informa 1–20. Os métodos de validação são idênticos no CIL. Usam Int32.TryParse, trocam falha ou valor não positivo por 1 e limitam valores altos a 20. Validated altera o texto. A ordem real de conversão pelo vínculo Windows Forms, sobretudo para texto inválido, requer execução da interface. Não há tratamento especial de Controversy. As rotinas de cores 252 e 411 têm somente autorreferência direta, sem ativação externa identificada.

Os handlers 263 e 422 descartam exceções dentro de IL_0031–0640 e IL_0051–079B, respectivamente, com limite final exclusivo. Os construtores precedem essas regiões. Uma falha de vínculo pode ser ocultada. Não se deve atribuir a esses handlers a captura de toda falha de construção.

**Gravações indiretas.** 749 e 1233 verificam se o objeto Personality está presente. Nenhum deles verifica B nesse ponto. 672 e 673 também não rejeitam B igual a zero localmente. Na simulação isso produz endereços 28 a 35. O efeito real depende das primitivas e do processo. A presença do objeto não comprova uma leitura válida.

- Player também pode chegar a 673 por 20 (movimentos), 1085 (clonagem), 1144–1146 (elenco) e 423 (dados pessoais).
- Coach também pode chegar a 673 pela tela de atributos técnicos, 205 → 206/IL_000E → 1233, além da tela 263 → 264. A ordem em 1233 é Attributes, Personality e Contract, com verificações independentes de presença. Não é necessário editar um campo de personalidade para que ocorra a chamada.

## 5. Clonagem e reutilização da origem

A chave 5016 carregada em 1080/IL_00C1 é “Atributos a não clonar”. A chave 5009 é o quinto item de 1081, índice 4, inicialmente desmarcado. O RID 1085 percorre CheckedIndices em IL_0102. **Marcar Personalidade exclui o grupo da cópia.**

1. 1083 constrói currentP. Para cada destino, 1085 cria dois Player e conserva o segundo no local 2. O local 3 recebe a referência de currentP em IL_0042–0047.
2. Em IL_007B–0087, o local 3 recebe a referência de personalidade de currentP. É o mesmo Player. IL_0098 lê o Pointer do destino e IL_009D o atribui ao componente do objeto de trabalho. Os oito atributos ainda são os da origem.
3. Se o índice 4 estiver marcado, IL_01E9–01F0 substitui o componente inteiro pela personalidade do local 2. O objeto de trabalho passa a referenciar os valores do destino.
4. Em IL_0304, 749 salva o local 3. Na rota normal, 673 é chamado nos dois casos. Preservar os valores do destino significa regravá-los. Não há uma instrução para omitir os oito bytes nesse caso.

| Cenário simulado | Valores enviados | Estado de currentP ao terminar |
|---|---|---|
| Desmarcado, destinos A e B | Origem para A e origem para B | Valores da origem, Pointer de B |
| Marcado, destinos A e B | Valores de A para A e de B para B | Componente de B |
| Marcado para A, depois desmarcado para B sem recarregar | Valores de A para A, depois de A para B | Valores de A, Pointer de B |

Exemplo reproduzido com vetores de oito bytes em ordem física. Origem 1–8, destino A 5–12 e destino B 10–17. No terceiro cenário, B recebeu 5–12 no modelo, embora a origem inicial fosse 1–8. O efeito depende da reutilização da mesma instância. A análise não demonstra que a memória original do jogador tenha sido sobrescrita. O que se altera comprovadamente nessa sequência é a referência mantida em currentP.

Só 1083 e 1085 referenciam diretamente esse campo na imagem. Não foi identificada restauração da origem ao fim de 1085. Os finally descartam enumeradores e o catch exibe erro. A mensagem de sucesso não verifica os retornos de gravação descartados em 673. Permanecem para homologação o ciclo real de reabertura da tela, a persistência em partida e as interações com outros grupos de clonagem.

## 6. Reprodução e limites

Na raiz, com Python 3 sem otimização.

```sh
python tools/verificar_personalidade.py
python tools/personalidade.py --original /pasta/do/FMRTE2008 /pasta/do/FM2008.mapping
```

O [extrator](../../tools/personalidade.py) com --original confere SHA-256 da imagem, deslocamentos IL, opcodes, operandos e identificadores dos XML. Sem os originais, utiliza as listagens e os rótulos versionados. O [verificador](../../tools/verificar_personalidade.py) compara os CSVs regenerados em diretório temporário e reaproveita os modelos das fases anteriores.

Os testes percorrem 20 combinações de rota e build, 640 atribuições individuais (0, 1, 20 e 255), 52 entradas nos dois validadores, 12 sequências de clonagem e quatro bases nulas. As ramificações de classificação são verificadas no CIL, e as operações de memória são simuladas. O ensaio de clonagem interpreta os trechos de 1085 referentes a Personality e chama a simulação de 673. Não executa todo o formulário, os demais componentes ou um processo Windows. Nenhuma alteração no comportamento original foi realizada.
