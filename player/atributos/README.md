# Fase 04.2 — PlayerAttributes

**Resultado.** Os 54 campos têm leitura e gravação simétricas nas quatro builds. Há uma diferença entre preservar o byte original e reenviar seu valor visível. Com multiplicador 5, o byte 99 aparece como 19. Sem uma chamada ao setter, a gravação direta mantém 99. Se o controle devolver 19 ao setter, o resultado é 95. As predefinições também tentam alterar CA e PA em um objeto temporário que não participa da gravação da tela.

## 1. Fonte, escopo e índices

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os rótulos vêm dos XML originais. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram necessários apenas o leitor CIL e suas dependências. Nenhum comportamento do editor foi alterado.

| Evidência | Conteúdo |
|---|---|
| [Mapa dos 54 atributos](mapa.csv) | Grupo, propriedade, controle, label, textos em dois idiomas, vínculo, get/set, tokens, campo privado, deslocamentos e IL de cada operação |
| [Auditoria individual](auditoria.csv) | 432 combinações de atributo, build e tipo. Cada linha documenta a origem do ponteiro e as duas operações |
| [Índice de métodos](metodos.csv) e [instruções CIL](cil.csv) | 165 métodos e 11.479 instruções, incluindo a inicialização completa dos controles |
| [Chamadas](chamadas.csv) e [eventos](eventos.csv) | Destinos internos por RID, construtores, delegados e 175 registros na interface |
| [Conversões](conversoes.csv) e [predefinições](presets.csv) | 512 entradas para os dois multiplicadores e sete conjuntos de valores |

Usar o RID decimal junto com o deslocamento IL hexadecimal. O índice aponta para a [listagem integral](../../cil/listagens). Os blocos mostram sucessores na última instrução. As regiões protegidas remetem às [cláusulas](../../cil/excecoes.csv). O escopo se sobrepõe às fases anteriores.

PlayerAttributes, TypeDef 0x02000032, declara 114 métodos, 1.659 instruções, 56 campos e 55 propriedades. Os 54 atributos são bytes privados. Há também pointer público Int32 e _pID privado Int32. PID tem acessores 954/955, sem uso externo direto encontrado. 958 não inicializa PID e 959 não o grava. Foram mantidas as grafias originais, inclusive Dribling e Stamia.

## 2. Resolução dos ponteiros

P é o ponteiro recebido pelo construtor e B é a base compartilhada por atributos e posições. Para cada linha do mapa, o endereço é B mais o deslocamento do atributo. O valor B vem de uma leitura Int32 em P mais o deslocamento da tabela. Somar os dois deslocamentos diretamente a P eliminaria uma indireção necessária.

| Build | Jogador, RID 785 | Jogador-técnico, RID 784 | Campos conferidos |
|---|---:|---:|---:|
| 8.0 · 44497 | +200 | −92 | 54 + 54 |
| 8.0.1 · 48774 | +204 | −88 | 54 + 54 |
| 8.0.2 · 52395 | +204 | −88 | 54 + 54 |
| 8.0.2 · 52512 | +204 | −88 | 54 + 54 |

- O construtor 956 usa 785. O 957 usa 784 somente com type igual a 1 e 785 nos demais casos. Ambos armazenam B e chamam 958.
- Na árvore, 116 direciona a página para 123. Em 1133, personType 0 usa 780 e 956 em IL_0021. O modo 2 usa 1183, 1177 e 957 em IL_004D. O valor 2 da interface conduz à consulta de Persons. É o retorno 1 de 1177 que seleciona o layout híbrido. Ver [Fase 03](../../pesquisa/README.md).
- A construção integral de Player chama 957 em 747/IL_00A6. A carga parcial pula essa criação. Os seletores de perfil e os marcadores necessários ao reconhecimento de Persons estão na [Fase 04](../README.md). As builds 8.0.2 coincidem na tabela acima, mas têm marcadores distintos para identificar o híbrido.

## 3. Classificação conforme a interface original

O RID 1112 determina a categoria pelo grupo que recebe cada caixa de texto. O rótulo foi associado por grupo, linha e coluna, na mesma coordenada vertical e 117 unidades à esquerda. Os nomes de 1133 confirmam os vínculos das propriedades. Os números abaixo são relativos a B.

### Físicos · 11

| Propriedade | Offset | Get / set | Leitura 958 | Gravação 959 |
|---|---:|---|---|---|
| LeftFoot | +78 | 898 / 899 | IL_027A | IL_029A |
| RightFoot | +79 | 896 / 897 | IL_0291 | IL_02B2 |
| Acceleration | +88 | 884 / 885 | IL_031B | IL_0342 |
| Strength | +90 | 880 / 881 | IL_0349 | IL_0372 |
| Stamia | +91 | 878 / 879 | IL_0360 | IL_038A |
| Pace | +92 | 876 / 877 | IL_0377 | IL_03A2 |
| Jumping | +93 | 874 / 875 | IL_038E | IL_03BA |
| Balance | +96 | 868 / 869 | IL_03D3 | IL_0402 |
| Agility | +100 | 860 / 861 | IL_042F | IL_0462 |
| InjuryProne | +102 | 856 / 857 | IL_045D | IL_0492 |
| NaturalFitness | +104 | 852 / 853 | IL_048B | IL_04C2 |

### Mentais · 18

| Propriedade | Offset | Get / set | Leitura 958 | Gravação 959 |
|---|---:|---|---|---|
| OffTheBall | +59 | 918 / 919 | IL_0194 | IL_01AA |
| Creativity | +63 | 910 / 911 | IL_01F0 | IL_020A |
| Anticipation | +71 | 908 / 909 | IL_0207 | IL_0222 |
| Decision | +72 | 906 / 907 | IL_021E | IL_023A |
| Positioning | +74 | 904 / 905 | IL_0235 | IL_0252 |
| Flair | +80 | 894 / 895 | IL_02A8 | IL_02CA |
| TeamWork | +82 | 890 / 891 | IL_02D6 | IL_02FA |
| WorkRate | +83 | 888 / 889 | IL_02ED | IL_0312 |
| Influence | +94 | 872 / 873 | IL_03A5 | IL_03D2 |
| Dirtiness | +95 | 870 / 871 | IL_03BC | IL_03EA |
| Bravery | +97 | 866 / 867 | IL_03EA | IL_041A |
| Consistency | +98 | 864 / 865 | IL_0401 | IL_0432 |
| Aggression | +99 | 862 / 863 | IL_0418 | IL_044A |
| ImpMatch | +101 | 858 / 859 | IL_0446 | IL_047A |
| Versatility | +103 | 854 / 855 | IL_0474 | IL_04AA |
| Determination | +105 | 850 / 851 | IL_04A2 | IL_04DA |
| Composure | +106 | 848 / 849 | IL_04B9 | IL_04F2 |
| Concentration | +107 | 846 / 847 | IL_04D0 | IL_050A |

### Técnicos · 14

| Propriedade | Offset | Get / set | Leitura 958 | Gravação 959 |
|---|---:|---|---|---|
| Crossing | +53 | 930 / 931 | IL_010A | IL_011A |
| Dribling | +54 | 928 / 929 | IL_0121 | IL_0132 |
| Finishing | +55 | 926 / 927 | IL_0138 | IL_014A |
| Heading | +56 | 924 / 925 | IL_014F | IL_0162 |
| LongShots | +57 | 922 / 923 | IL_0166 | IL_017A |
| Marking | +58 | 920 / 921 | IL_017D | IL_0192 |
| Passing | +60 | 916 / 917 | IL_01AB | IL_01C2 |
| Penalty | +61 | 914 / 915 | IL_01C2 | IL_01DA |
| Tackling | +62 | 912 / 913 | IL_01D9 | IL_01F2 |
| FirstTouch | +76 | 902 / 903 | IL_024C | IL_026A |
| Technique | +77 | 900 / 901 | IL_0263 | IL_0282 |
| Corner | +81 | 892 / 893 | IL_02BF | IL_02E2 |
| LongThrows | +84 | 886 / 887 | IL_0304 | IL_032A |
| SetPieces | +89 | 882 / 883 | IL_0332 | IL_035A |

### Goleiro · 11

| Propriedade | Offset | Get / set | Leitura 958 | Gravação 959 |
|---|---:|---|---|---|
| GkHandling | +64 | 952 / 953 | IL_000D | IL_0012 |
| GkAerialAbility | +65 | 950 / 951 | IL_0024 | IL_002A |
| GkCmdOfArea | +66 | 948 / 949 | IL_003B | IL_0042 |
| GkCommunication | +67 | 946 / 947 | IL_0052 | IL_005A |
| GkKicking | +68 | 944 / 945 | IL_0069 | IL_0072 |
| GkThrowing | +69 | 942 / 943 | IL_0080 | IL_008A |
| GkOneOnOnes | +73 | 932 / 933 | IL_00F3 | IL_0102 |
| GkReflexes | +75 | 934 / 935 | IL_00DC | IL_00EA |
| GkEccentricity | +85 | 940 / 941 | IL_0097 | IL_00A2 |
| GkRushingOut | +86 | 938 / 939 | IL_00AE | IL_00BA |
| GkTendencyToPunch | +87 | 936 / 937 | IL_00C5 | IL_00D2 |

**Pés e atributos ocultos.** LeftFoot e RightFoot são bytes independentes em +78 e +79. A tela os coloca nos físicos e não exige complementaridade. InjuryProne também integra os físicos. Dirtiness, Consistency, ImpMatch e Versatility integram os mentais. Estes cinco últimos campos, frequentemente analisados como ocultos, possuem caixas visíveis no editor. A classificação em quatro grupos preserva a interface original. Não foi identificada uma quinta categoria ou conversão especial para esses campos. OffTheBall integra os mentais mesmo estando entre deslocamentos de atributos técnicos.

O intervalo +53 a +107 contém 55 posições. A classe acessa 54 e não usa +70. Não há evidência suficiente para atribuir significado a esse byte. O layout é esparso, sem duplicação de destino. A inversão MAC/MAD observada em [Positions](../README.md) ocorre em outros offsets e não se repete nos 54 pares deste recorte.

## 4. Multiplicadores, conversão e perda de precisão

641 inicializa AttributesRangeMultiplier em 5, também presente no config.xml original. 65 oferece as escalas 1–20 e 1–100. O botão de confirmação 68 usa 649 para gravar 1 quando selecionado o segundo item e 5 nos demais casos. 648 e 649 acessam um UInt8 sem guarda contra zero. Não foi observada oferta de valores arbitrários na tela de opções.

Nos 54 getters, a sequência é campo privado, configuração global, 648, div, conv.u1. Nos 54 setters, o argumento é multiplicado por 648 e convertido com conv.u1 antes de stfld. Os acessores consultam a configuração em cada chamada.

| Operação | Multiplicador 1 | Multiplicador 5 |
|---|---|---|
| Leitura visível | Byte original | Quociente inteiro por 5 |
| Setter | Valor recebido | Valor recebido × 5, reduzido a byte |
| Intervalo anunciado | 1–100 | 1–20 |
| Exemplo com byte 99 | 99 → 99 | 19 → 95 |
| Exemplo com byte 4 | 4 → 4 | 0 → 0 antes da validação |

O getter não arredonda ao mais próximo. Dos 101 valores internos entre 0 e 100, 80 perdem de uma a quatro unidades se forem reenviados ao setter na escala 1–20. A validação pode ainda substituir zero por 1. O setter não limita o produto a 100. Por exemplo, um argumento 52 com multiplicador 5 gera 260 e conv.u1 retém 4. O teste trata a chamada direta ao acessor. A aceitação desse texto pelo formulário depende da ordem dos eventos.

Configuração externa inválida com multiplicador zero alcançaria divisão por zero nos getters e em 1115. Com multiplicador 2, 1115 anunciaria 1–50, mas 1117 continuaria limitando o texto a 20. São condições simuladas fora das duas opções oferecidas.

## 5. Interface, cores e validação

1114 carrega os títulos 9001–9004 e chama 114, que procura traduções pelo nome do controle. Os 54 rótulos associados foram idênticos nos XML português e inglês, inclusive termos em inglês. 1133 limpa os vínculos anteriores e adiciona Text → Attributes.propriedade, de IL_008D até IL_0AB2. Em seguida chama 1118 para percorrer os controles e aplicar 1119. O evento Load de 1120 apenas retorna.

Cada caixa registra Enter → 1115, Leave → 1116 e Validated → 1117. O próprio grpBoxGKAtt tem os mesmos três registros em 1112/IL_52F5, IL_530C e IL_5323. Os handlers exigem TextBox, portanto esse grupo não constitui um 55º atributo. Os demais registros correspondem a nove cliques e um Load.

1115 destaca a caixa e anuncia 1 até 100 dividido pelo multiplicador. 1116 restaura o fundo e limpa a barra. 1117 usa Int32.TryParse, substitui texto inválido ou valor não positivo por 1, limita o máximo e chama 1119. A validação altera o texto e não chama diretamente o setter ou 959.

| Cor de 1119 | Escala 1–20 | Escala 1–100 |
|---|---:|---:|
| DarkGray | Até 5 | Até 25 |
| Gray | 6–10 | 26–50 |
| DarkBlue | 11–15 | 51–75 |
| Blue | 16–20 | 76–100 |

O texto não numérico em 1119 segue para preto. Um número acima do último limite retorna sem atribuir outra cor. A rotina não inverte a escala cromática para propensão a lesões ou outros valores indesejáveis.

## 6. Predefinições, operações coletivas e CA/PA

1121 percorre recursivamente os TextBox, define Text, chama WriteValue no primeiro vínculo e depois ValidateChildren. Para os cinco primeiros perfis, o botão sobrescreve InjuryProne com um valor específico e força WriteValue novamente. Os dois últimos aplicam o valor geral também a esse campo.

| RID / botão | Geral m=1 | Geral m=5 | InjuryProne interno m=1 / m=5 | CA / PA solicitadas |
|---|---:|---:|---:|---:|
| 1123 Legend | 100 | 20 | 1 / 5 | 200 / 200 |
| 1125 WClass | 80 | 16 | 2 / 10 | 160 / 190 |
| 1126 Inter | 70 | 14 | 3 / 15 | 140 / 170 |
| 1127 Pro | 60 | 12 | 4 / 20 | 120 / 150 |
| 1128 Average | 50 | 10 | 4 / 20 | 100 / 130 |
| 1129 Poor | 25 | 5 | 25 / 25 | 50 / 100 |
| 1130 VeryPoor | 5 | 1 | 5 / 5 | 1 / 50 |

**A escala pode mudar o resultado do mesmo botão.** Nos cinco primeiros perfis o valor especial é um literal visível fixo. A tabela mostra o resultado do setter se o vínculo transmitir esse literal. O valor geral é compensado pela escala. Os botões não implementam uma distribuição por posição ou função.

1131 e 1132 chamam 1122 com incremento ou decremento de uma unidade visível. A rotina ignora o retorno de TryParse, ajusta o número, chama WriteValue e só depois ValidateChildren ao terminar o percurso de cada nível. Uma unidade visível representa um ou cinco pontos internos, além da possível perda de resto. A ordem das chamadas não confirma que todo ajuste visual posterior tenha voltado ao objeto.

### Por que CA e PA não acompanham a gravação de atributos

- No modo 0, 1124 cria um Player local em IL_0013. Os setters 689 e 691 alteram Information em IL_0020 e IL_002C.
- No modo 2, cria Coach em IL_0051 e usa seu ponteiro para criar Player pelo construtor comum 744 em IL_005D. O caminho difere do construtor híbrido 746 usado na tela de informações. Os setters são chamados em IL_006A e IL_0076.
- Em ambos os casos, 1124 retorna sem reter o Player no controle e sem chamar 716 ou 749. 1134 acessa apenas Attributes. Logo, o fluxo identificado não persiste os pares CA/PA solicitados. A [Fase 04.1](../info/README.md) descreve a gravação efetiva de PlayerInfo.

## 7. Auditoria das operações e inconsistências

958 lê cada byte via 597 e armazena diretamente no campo privado. 959 lê esse mesmo campo, usa o mesmo deslocamento, chama 605 e descarta o retorno com pop. Não passa pelos getters de exibição, não seleciona apenas os valores modificados e não testa o resultado das 54 operações. 605 → 1412 solicita um byte, conforme a [Fase 02](../../memoria/README.md).

Existem dois locais diretos de chamada de 959. A tela de atributos usa 1134/IL_000E, após verificar a referência. Player.savePlayer usa 749/IL_00A9, inclusive em operações iniciadas em outras páginas. A clonagem em 1085 pode redirecionar pointer antes dessa segunda rota. A preservação do byte cru depende de quais setters foram chamados antes. Não foi confirmada perda automática apenas por abrir a página.

| Ponto | Evidência | Situação |
|---|---|---|
| Leitura e gravação trocadas | 54 pares com tokens e campos iguais | Nenhuma troca encontrada |
| Offset +70 | Ausente nas duas rotinas | Função externa desconhecida |
| Precisão da escala | div e mul com conv.u1 | Perda reproduzida com reatribuição |
| InjuryProne | Cinco literais independentes da escala | Resultado interno dependente do multiplicador |
| CA/PA | Objeto temporário em 1124 | Sem gravação por essa rota |
| Atualização em massa | WriteValue antes de ValidateChildren | Ordem confirmada, efeitos finais em Windows pendentes |
| Confirmação da gravação | 54 retornos descartados | Não há confirmação individual local |

## 8. Reprodução

Na raiz do repositório, executar Python 3 sem otimização.

```sh
python tools/verificar_atributos.py
python tools/atributos.py --original /pasta/do/FMRTE2008 /pasta/do/FM2008.mapping
```

O [extrator](../../tools/atributos.py) confere SHA-256, deslocamentos IL, opcodes e operandos da imagem, além dos identificadores dos XML originais. Sem --original, reaproveita os rótulos versionados. O [verificador](../../tools/verificar_atributos.py) regenera os CSVs em diretório temporário e compara os bytes. Reúsa o simulador de Player e testa oito ciclos sem edição, 432 alterações isoladas, 27.648 combinações dos acessores, 318 casos de validação e cor e 14 ramos de predefinição.

Os serviços de memória, controles e chamadas de framework são simulados. A auditoria de cada build usa os valores extraídos do FMRTE.exe. Não houve execução contra partidas, alteração do editor ou homologação de persistência. Para a modernização, ficam pendentes a ordem real dos eventos nos limites da escala, o comportamento após mudar a configuração com a tela aberta e a comparação dos valores após salvar e recarregar, especialmente CA, PA e InjuryProne.
