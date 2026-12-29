# Fase 04.3 — Positions

**A inversão MAC/MAD acontece em savePositions, RID 845.** A interface associa o centro ao campo central e a direita ao campo direito. A leitura também preserva essa associação. A gravação envia o valor direito para +48 e o central para +49. Dos 25 campos, 23 mantêm o mesmo deslocamento nos dois sentidos. O comportamento se repete nos dois layouts das quatro builds.

Esta fase documenta o editor original. Os testes esperam a inversão observada e não introduzem correções.

## 1. Evidência e cobertura

A fonte primária é o [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os arquivos de idioma vêm da mesma distribuição. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram necessários apenas o leitor CIL e suas dependências. Os nomes MAC e MAD identificam as funções no editor. A atribuição semântica de cada byte pelo jogo em execução não foi verificada nesta fase.

| Índice | Uso |
|---|---|
| [Métodos](metodos.csv) e [instruções](cil.csv) | 111 métodos e 8.622 instruções. Chave composta por RID decimal e IL hexadecimal. Inclui símbolos, operandos, blocos, regiões try e sucessores no fim do bloco |
| [Mapa de campos](mapa.csv) | Controle, rótulo, coordenadas, propriedade, acessores, campo privado, tokens de offset e chamadas de leitura e gravação |
| [Auditoria](auditoria.csv) | 200 combinações de campo, tipo e build. Inclui IL de inicialização dos dois offsets e diferença entre destinos |
| [Chamadas](chamadas.csv) | Referências internas por origem, IL, opcode e destino |
| [Eventos](eventos.csv), [botões](botoes.csv) e [idiomas](idiomas.csv) | 90 inscrições, 28 atribuições dos 15 botões e 42 chaves dos XML |

O índice aponta para [cil/listagens](../../cil/listagens). A [tabela de exceções](../../cil/excecoes.csv) complementa as instruções. O recorte inclui métodos das fases anteriores, sem somar novamente a cobertura global.

## 2. Estrutura, construção e ponteiros

FMRTE.GameClasses.Positions é o TypeDef 0x02000031. Seus 56 métodos contêm 589 instruções. Há 26 campos privados e 26 propriedades. Pointer é Int32 com acessores 790/791. As outras 25 propriedades são UInt8, com acessores 792–841. O editor chama os grupos de Posição e Nova Posição. Aqui, posições naturais ou básicas designam o primeiro grupo. O CIL não estabelece como o jogo calcula a naturalidade a partir deles.

P é a referência da entidade. B é o Int32 lido no endereço P mais o deslocamento da tabela. Uma posição ocupa o endereço B mais o offset da seção 3. Existe uma leitura intermediária obrigatória.

| Build | Inicializador | Jogador, RID 785 | Híbrido, RID 784 | Simétricos / cruzados |
|---|---:|---:|---:|---:|
| 8.0 · 44497 | 756 | +200 | −92 | 46 / 4 |
| 8.0.1 · 48774 | 755 | +204 | −88 | 46 / 4 |
| 8.0.2 · 52395 | 754 | +204 | −88 | 46 / 4 |
| 8.0.2 · 52512 | 754 | +204 | −88 | 46 / 4 |

O seletor 758 encaminha as duas 8.0.2 ao mesmo inicializador. Cada contagem considera dois tipos de pessoa e 25 campos. Os quatro cruzamentos por build representam as mesmas duas propriedades nos dois tipos.

- Na página playerPositions, 116/IL_0391 chama 124 em modo 0. Em 394, 780 obtém P e 842 resolve B por 785.
- Na página playerAndStaffPositions, 116/IL_0369 chama 124 em modo 2. O RID 394 obtém P por 1183, consulta 1177 e chama 843 em IL_004D. O construtor usa 784 apenas quando o subtipo é 1. Os demais valores seguem por 785. O modo de tela 2 e o subtipo 1 têm funções diferentes.
- Na construção completa de Player, 747/IL_0094 chama 843. A carga parcial pula o componente. Os dois construtores de Positions gravam B em pointer antes de chamar 844.
- **Argumento ignorado.** Embora loadPositions(int32 ptr) seja público, suas 176 instruções não incluem ldarg.1. A leitura usa o campo pointer da instância. Nos construtores o valor armazenado coincide com o argumento. Passar outro argumento isoladamente não redirecionaria a carga.
- [PlayerAttributes](../atributos/README.md) resolve a mesma base por 956/957. Positions usa +28 a +52. Os 54 atributos usam +53 a +107, exceto +70. Os conjuntos não se sobrepõem. O RID 959 não escreve nos campos de Positions.

## 3. Inventário dos 25 campos

Os offsets são relativos a B. A coluna de gravação segue o campo privado até o endereço que efetivamente recebe o byte. A classificação dos atalhos segue as instruções de cada botão.

### Posições básicas e lados

| Propriedade | Get / set | Ler | Gravar | IL 844 / 845 | Atalhos |
|---|---|---:|---:|---|---|
| PosGK | 840 / 841 | +28 | +28 | IL_000D / IL_0012 | G. Redes |
| PosSweeper | 838 / 839 | +29 | +29 | IL_0024 / IL_002A | Libero |
| PosDefender | 836 / 837 | +30 | +30 | IL_003B / IL_0042 | DC |
| PosDefMid | 834 / 835 | +31 | +31 | IL_0052 / IL_005A | MDC |
| PosMidfielder | 832 / 833 | +32 | +32 | IL_0069 / IL_0072 | ME, MC, MD |
| PosAtcMid | 830 / 831 | +33 | +33 | IL_0080 / IL_008A | MAE, MAC, MAD |
| PosAtacker | 828 / 829 | +34 | +34 | IL_0097 / IL_00A2 | AC |
| PosWingBack | 826 / 827 | +35 | +35 | IL_00AE / IL_00BA | Ala E, Ala D |
| PosFreeRole | 824 / 825 | +36 | +36 | IL_00C5 / IL_00D2 | Nenhum |
| PosRightSide | 822 / 823 | +37 | +37 | IL_00DC / IL_00EA | DD |
| PosLeftSide | 820 / 821 | +38 | +38 | IL_00F3 / IL_0102 | DE |
| PosCenterSide | 818 / 819 | +39 | +39 | IL_010A / IL_011A | Nenhum |

### Novas posições

| Propriedade | Get / set | Ler | Gravar | IL 844 / 845 | Atalhos |
|---|---|---:|---:|---|---|
| NewPosLeftDefender | 816 / 817 | +40 | +40 | IL_0121 / IL_0132 | DE |
| NewPosCenterDefender | 814 / 815 | +41 | +41 | IL_0138 / IL_014A | DC |
| NewPosRightDefender | 812 / 813 | +42 | +42 | IL_014F / IL_0162 | DD |
| NewPosDefCM | 810 / 811 | +43 | +43 | IL_0166 / IL_017A | MDC |
| NewPosMidLeft | 808 / 809 | +44 | +44 | IL_017D / IL_0192 | ME |
| NewPosMidCenter | 806 / 807 | +45 | +45 | IL_0194 / IL_01AA | MC |
| NewPosMidRight | 804 / 805 | +46 | +46 | IL_01AB / IL_01C2 | MD |
| NewPosAtcMidLeft | 802 / 803 | +47 | +47 | IL_01C2 / IL_01DA | MAE |
| NewPosAtcMidCenter | 794 / 795 | +48 | +49 | IL_01F0 / IL_020A | MAC |
| NewPosAtcMidRight | 792 / 793 | +49 | +48 | IL_01D9 / IL_01F2 | MAD |
| NewPosAtcCenter | 796 / 797 | +50 | +50 | IL_0207 / IL_0222 | AC |
| NewPosWingBL | 798 / 799 | +51 | +51 | IL_021E / IL_023A | Ala E |
| NewPosWingBR | 800 / 801 | +52 | +52 | IL_0235 / IL_0252 | Ala D |

Os 25 deslocamentos são contíguos e únicos em cada sentido. O RID 844 chama 597 uma vez por campo. O RID 845 chama 605 para todos os campos, mesmo sem alteração. Cada retorno é descartado com pop. O RID 1412 solicita um byte, conforme a [auditoria de memória](../../memoria/README.md). Não há confirmação de escrita individual, transação ou reversão local.

## 4. Prova da inversão MAC/MAD

| Etapa | MAC, centro | MAD, direita |
|---|---|---|
| Registro em 371 | IL_2C31 → 381 | IL_2B68 → 382 |
| Campo específico do botão | txtPlayerNewPosAtcMidCenter | txtPlayerNewPosAtcMidRight |
| Vínculo em 394 | IL_0492 | IL_0461 |
| Propriedade | NewPosAtcMidCenter, 0x17000071 | NewPosAtcMidRight, 0x17000070 |
| Campo privado | 0x0400037D | 0x0400037C |
| Leitura em 844 | IL_01F0, +48 | IL_01D9, +49 |
| Gravação em 845 | IL_020A, +49 | IL_01F2, +48 |

Em 845/IL_01E6 o editor carrega o offset central 0x0400031E, mas em IL_01ED lê o campo direito. Depois carrega o offset direito 0x0400031F em IL_01FE e lê o campo central em IL_0205. O cruzamento é demonstrado pelos tokens mesmo sem interpretar os textos traduzidos. O fato de a caixa direita aparecer acima da central também não explica a troca. Cada vínculo usa a propriedade correspondente ao controle.

### O que acontece ao salvar

Exemplo com +48 igual a 5 e +49 igual a 17. Cada linha independente parte desse estado, exceto onde indicado. A simulação supõe que ambas as gravações terminam com sucesso, sem interferência externa.

| Ação | +48 após gravar | +49 após gravar |
|---|---:|---:|
| Salvar sem editar | 17 | 5 |
| Salvar novamente a mesma instância, sem recarregar | 17 | 5 |
| Recarregar após a primeira gravação e salvar de novo sem editar | 5 | 17 |
| Acionar MAC e salvar | 17 | 20 |
| Acionar MAD e salvar | 20 | 5 |
| Acionar MAC e MAD e salvar | 20 | 20 |

O RID 845 não troca os campos privados da instância. A segunda inversão depende de nova leitura dos bytes já trocados. Entre os 400 pares ordenados de 1 a 20, os 380 distintos expõem o defeito e os 20 iguais o ocultam. Essa é uma contagem combinatória, não uma estimativa da frequência em partidas.

### Rotas que alcançam a gravação

| Origem | Chamada observada | Condição relevante |
|---|---|---|
| Página de posições | 395/IL_000E → 845 | Componente presente |
| Movimentos preferidos | 20/IL_001C → 749 | Positions presente em Player |
| Dados pessoais | 423/IL_0156 → 749 | Mesma condição |
| Clonagem | 1085/IL_0304 → 749 | Depende da instância e ponteiro do destino |
| Recuperação física | 1144/IL_0085 → 749 | Por jogador processado |
| Remoção de suspensão | 1145/IL_0085 → 749 | Por jogador processado |
| Inspiração do elenco | 1146/IL_013F → 749 | Por jogador processado |

O caminho comum é 749/IL_0096 → 845. Os únicos chamadores diretos encontrados de 845 são 395 e 749. O botão central 131 chama o save virtual do controle ativo. A página de atributos isolada usa 1134 → 959. A clonagem obtém e substitui Pointer em 1085/IL_00E6 e IL_00EB, e o caso 6 pode substituir Positions em IL_0212. A rota alcançável não prova que todo clique termine em gravação bem-sucedida.

## 5. Interface e conversões

371 associa Enter, Leave e Validated às 25 caixas e registra 15 cliques. 373 aplica as chaves 9005 e 9006 e chama 114. A associação entre rótulos e caixas usa o mesmo grupo e distância vertical máxima de três unidades. Os vínculos de dados foram extraídos separadamente do RID 394. Ele limpa os vínculos anteriores, associa Text às 25 propriedades e chama 378 em IL_052D.

- Os getters e setters leem e atribuem o byte sem dividir, multiplicar ou arredondar. Não há chamada a 648, o multiplicador de PlayerAttributes. O domínio numérico do byte é 0–255. A faixa anunciada pela tela é 1–20.
- 374 destaca a caixa e exibe a faixa. 375 restaura o fundo e limpa a mensagem. 376 usa Int32.TryParse, limita valores superiores a 20 e troca valores inválidos ou não positivos por 1. A correção do texto não demonstra sozinha a atualização do objeto.
- 377 usa DarkGray até 5, Gray até 10, DarkBlue até 15 e Blue até 20. Na chamada direta, texto inválido recebe preto e número acima de 20 retorna sem atribuir nova cor. 378 percorre recursivamente os controles.
- Os 15 atalhos atribuem o texto 20, chamam WriteValue no primeiro vínculo de cada caixa e depois ValidateChildren. Não chamam 845 diretamente. O goleiro e o líbero alteram uma caixa cada. Os 13 demais alteram duas. Não há limpeza explícita das outras posições.

**Outras particularidades.** DE e DD atribuem o lado correspondente e a nova posição defensiva, sem alterar PosDefender. DC altera PosDefender e NewPosCenterDefender. Os atalhos MAC e MAD alteram PosAtcMid e a nova posição específica, sem alterar PosCenterSide ou PosRightSide. Nenhum botão atribui diretamente PosFreeRole ou PosCenterSide. Os dados não demonstram que essas diferenças sejam defeitos.

Os XML em português e inglês apresentam textos quase iguais para label57 e label69. O primeiro é o meio-campo ofensivo central (+48), e o segundo, apesar da descrição semelhante, acompanha NewPosAtcCenter (+50), acionado por AC. A diferença de pontuação não identifica adequadamente a função. O campo +50 é simétrico. O texto ambíguo é independente da inversão de +48/+49.

## 6. Reprodução

Na raiz do repositório, com Python 3 sem otimização.

```sh
python tools/verificar_posicoes.py
python tools/posicoes.py --original /pasta/do/FMRTE2008 /pasta/do/FM2008.mapping
```

O [extrator](../../tools/posicoes.py) confere a imagem, os deslocamentos IL, os opcodes, os operandos e os XML. Sem --original usa as listagens e os textos já versionados. O [verificador](../../tools/verificar_posicoes.py) compara a reprodução dos CSVs, interpreta os acessores e as instruções de memória sobre um dicionário local e modela os eventos de texto. O destino esperado é definido separadamente da extração dos offsets de escrita.

São 800 atribuições individuais (0, 1, 20 e 255), 120 combinações de atalho e layout, oito sequências de gravação e recarga, 400 pares de centro e direita na rotina comum e 26 entradas de validação e cor. Os atalhos são testados a partir dos alvos de WriteValue, sem executar Windows Forms. O ensaio não abre processo nem altera partidas. Permanecem pendentes a validação dinâmica dos nomes de posição no jogo, o momento de atualização dos vínculos, a persistência após recarga real e o efeito de gravações parciais.
