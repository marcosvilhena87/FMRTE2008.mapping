# Fase 05 — Coach, CoachAttributes e Persons

O editor parte de PERSON para os três subtipos. Na imagem 52395, a referência dos 40 atributos fica no mesmo ponto relativo a ACTUAL_NON_PLAYER nos três casos. A leitura de CA, PA e reputações do híbrido fica oito bytes adiante em relação à mesma base. A [Fase 05.1](consolidacao/README.md) confirmou a diferença nas funções nativas de leitura e escrita da 52395.

## Evidência e reprodução

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

A comparação nativa usa o fm.exe 8.0.2.52395 fornecido, PE32, base 0x00400000, SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d. As outras builds são perfis do editor. Não houve execução do jogo, alteração de partidas ou publicação dos binários.

|Tipo e TypeDef|Campos|Métodos|Propriedades|
|---|---:|---:|---:|
|Persons 0x02000047|109|28|2|
|Coach 0x02000048|28|40|20|
|CoachAttributes 0x02000049|41|83|40|

Os três tipos públicos derivam de System.Object. [Inventário](inventario.csv) apresenta assinaturas, tokens, acessos e acessores. Os 151 métodos do núcleo reúnem 3.018 instruções. O recorte ampliado inclui [182 referências diretas externas](referencias.csv) e rotas auxiliares. Foram conferidos 398 métodos e 26.384 instruções com a imagem do editor. Use o RID decimal em [métodos](metodos.csv) para localizar [cil0](cil0.csv), [cil1](cil1.csv) ou [cil2](cil2.csv), que separa os dois InitializeComponent. Cada linha identifica IL hexadecimal, bloco, instrução, operando, símbolo e região protegida. [Chamadas](chamadas.csv) conserva os tokens declarados, inclusive delegados e alvos virtuais.

## 1. Localização, índice e pesquisa

586/0068 chama 1175 e passa a assinatura retornada à busca em 0070. 609 lê o ponteiro em candidato+4, confere a primeira palavra contra OffsetPersonsList e chama 1174 para cada correspondência. Esse método lê V e N em lista+4 e lista+8. 1193 inicializa os estáticos e a coleção coachsIndexs. Os acessores 1166–1169 têm zero referências diretas detectadas. O código também opera nos campos diretamente.

|Build|RID|Assinatura de busca|Lista|Tipo 0|Tipo 1|Tipo 2|
|---|---:|---:|---:|---:|---:|---:|
|44497|1173|22395140|22403224|22501220|22721572|22491308|
|48774|1172|22553460|22561544|22661292|22882132|22651372|
|52395|1171|22634196|22642280|22742756|22977756|22732836|
|52512|1170|22634196|22642280|22742772|22977772|22732852|

[Builds](builds.csv) e [constantes](constantes.csv) diferenciam a assinatura, o marcador de lista e os marcadores de pessoa. Os quatro inicializadores têm 106 atribuições cada. A coincidência de assinaturas das duas últimas versões não torna os três marcadores intercambiáveis.

D(x) indica leitura de quatro bytes. 1176 limpa a coleção, percorre i < N−1 e armazena índices originais para os três marcadores. Não se comprovou que a última posição seja sentinela. 1183 obtém P = D(V+4i). 1177 compara D(P) e devolve 0 para técnico, 1 para jogador-técnico, 2 para treinador humano ou −1. O valor desconhecido não tem ramo especializado em 1232, mas ainda alcança o trecho comum. 1233 também realiza o trecho comum antes do switch.

1184 procura o ID por 1182 e devolve o primeiro resultado. 1185 separa a consulta por espaços. Com uma palavra, testa o início de primeiro nome, sobrenome e nome comum. Com várias, procura primeiro um prefixo do primeiro nome, depois um prefixo do sobrenome nos termos seguintes. O laço pode adicionar o mesmo índice mais de uma vez. O nome comum tem preferência na exibição. 1186, 1190 e 1191 partem do índice. 1187–1189 partem de P. 1228–1230 usam referências de nome já carregadas. O caminho 771 verifica referência nula pelo ajuste de 36, lê D(Nome+36) e depois o ponteiro em +8 antes do leitor UTF-16LE 594. Ver [identidade](../player/identidade/README.md). [Resolução](resolucao.csv) documenta os locais de leitura de ponteiro e inclui resolvedores também presentes na auditoria.

## 2. Herança e endereçamento nativo

Os nomes das classes abaixo vêm dos descritores RTTI. [Herança](heranca.csv) registra 104 entradas em quatro hierarquias, inclusive PERSON. Caminhos repetidos podem compartilhar uma base virtual. [Tabelas](tabelas.csv) lista 27 tabelas, localizadores e primeiras funções. O é o início do objeto completo, Q é ACTUAL_NON_PLAYER e P é PERSON.

|Classe mais derivada em 52395|Q−O|P−O|ACTUAL_PERSON−O|Tabela em P|
|---|---:|---:|---:|---|
|ACTUAL_NON_PLAYER|0|52|88|0x015B06E4|
|ACTUAL_PLAYER_AND_NON_PLAYER|232|292|328|0x015E9CDC|
|HUMAN_NON_PLAYER|0|668|704|0x015AE024|

A classe humana estende ACTUAL_NON_PLAYER, que inclui NON_PLAYER e ACTUAL_PERSON. Em 0x00CDC413 a instrução instala em O+4 a vbtable 0x015AE41C. As entradas 664 e 700 relativas a O+4 levam a O+668 e O+704. Os localizadores das tabelas virtuais confirmam os dois deslocamentos. A [análise do híbrido](../player/hibridos/README.md) detalha os caminhos por ACTUAL_PLAYER e ACTUAL_NON_PLAYER.

|Campo relativo a P|Técnico|Híbrido|Humano|
|---|---:|---:|---:|
|Referência T dos atributos|−8|−16|−624|
|Reputação local|−44|−44|−660|
|Reputação atual|−42|−42|−658|
|Reputação mundial|−40|−40|−656|
|CA|−38|−38|−654|
|PA|−36|−36|−652|

**Comparação com Q.** Em todos os casos T = D(Q+44). Para comum e humano as cinco leituras Int16 correspondem a Q+8, +10, +12, +14 e +16. Para o híbrido correspondem a Q+16, +18, +20, +22 e +24. A diferença decorre de P−Q = 60 no híbrido e do uso dos mesmos cinco offsets de P do técnico comum. Os [acessores nativos](consolidacao/nativo.csv) usam Q+8 a Q+16 também no híbrido. O conjunto de jogador em PlayerInfo permanece separado. Nenhum endereço foi ajustado.

## 3. Construção, dados pessoais e salvamento

1231 chama 1232 com ponteiro e tipo. O switch em 0011 leva a 009A, 0027 e 0136 respectivamente. 1179 e 1180 resolvem T para comum e humano. O híbrido usa a subtração literal em 1232/0029–002C. 1314 chama 1315 com T. Os três ramos convergem em 0214.

|Campo de Coach|Base P|Largura|Comportamento|
|---|---|---:|---|
|ID|+20|4|Leitura|
|Primeiro nome, sobrenome, nome comum|+44, +48, +52|4 cada|Referências|
|País|+80|4|Ponteiro|
|Dia relativo e ano|+72, +74|2 cada|DayOfYear menos um e ano|
|Jogos principais e sub-21|+91, +92|1 cada|Byte|
|Gols principais e sub-21|+93, +94|1 cada|Byte|

Os seis bytes exclusivos do humano são FinancialControl −32, SquadDiscipline −31, Loaylty −30, TacticalConsitency −29, DomesticPlayerBias −28 e HandsOnAproach −27. A grafia segue o binário. A lealdade do humano não equivale à propriedade Loyalty da personalidade. 263 oculta esses seis campos para não humanos, mas ainda configura os vínculos. 1233 só os grava pelo caso 2.

1233 salva Attributes, Personality e Contract quando os objetos existem, depois reenvia dez campos pessoais. O switch 0131 leva o tipo 0 a 0143 e o tipo 2 a 01BC. Ambos salvam habilidades e reputações. O tipo 1 vai diretamente a 02C4. As cinco leituras técnicas do híbrido ficam sem escrita, mesmo se o objeto tiver sido alterado. A rota de Coach preserva os quatro endereços de identidade. [Player híbrido](../player/consolidacao/README.md) usa outros endereços ao salvar.

## 4. Atributos, treinamento e predefinições

[Atributos](atributos.csv) cruza os 40 nomes, controles, tokens dos campos, acessores, escala e instruções. [Pares](pares.csv) informa o deslocamento efetivo de cada campo nas quatro builds. 1315 lê e 1316 grava os bytes T+28 a T+67 na mesma posição. A escala é aplicada na propriedade gerenciada.

|Faixa em T|Propriedades sem prefixo Coach|Escala|
|---|---|---|
|28–34|AttackTrend, Business, Technique, Directness, Discipline, FreeRoles, Interference|Direta|
|35–40|Marking, Offside, Patience, Pressing, Resources, Youngsters|Direta|
|41|Determination|Multiplicador|
|42–48|BuyingPlayer, MindGames, SittingBack, Playmaker, UseOfSubs, Depth, Flamboyancy|Direta|
|49–53|Flexibility, TrainHard, Rotation, Tempo, Width|Direta|
|54–59|Outfield, Goalkeepers, JudgingCA, JudgingPA, ManHandle, Motivating|Multiplicador|
|60–67|Physio, Tactics, Attacking, Defending, Fitness, Mental, Technical, Tactical|Multiplicador|

No total são 25 diretos, validados por 210 em 1–20, e 15 escalados, validados por 189 em 1–100 quando o multiplicador é 1 ou 1–20 quando é 5. O getter divide por inteiro e o setter multiplica e converte para byte. Com fator 5, 99 pode voltar como 95 se o vínculo reenviar 19. O salvamento direto sem passar pelo setter conserva o byte. Technique e Technical são campos diferentes, assim como Tactics e Tactical.

|RID|Perfil|Texto aplicado|CA|PA|
|---|---|---:|---:|---:|
|195|Legend|20|200|200|
|197|World Class|16|160|190|
|198|International|14|140|170|
|199|Pro|12|120|150|
|200|Average|10|100|130|
|201|Poor|5|50|100|
|202|Very Poor|1|1|50|

193 percorre controles recursivamente, altera TextBox, chama WriteValue no primeiro vínculo e valida. 194 usa TryParse, soma ou subtrai um e também força o vínculo. 203 e 204 selecionam a direção. Os [sete perfis](perfis.csv) passam o mesmo literal em ambas as escalas. Assim, se o vínculo aceitar 20, um atributo escalado recebe byte 20 com fator 1 ou 100 com fator 5. [Efeitos](efeito_perfis.csv) projeta as 42 combinações. 196 altera CA e PA de currentS. 206 chama 1233 ao salvar. Os botões não programam sessões de treino nem calculam estrelas. Não foi identificado um calendário de treino nesses tipos.

## 5. Interface e estruturas compartilhadas

110/030A cria [quatro, sete e três páginas](paginas.csv) para os tipos 0, 1 e 2. 116 encaminha detalhes técnicos por 117 e atributos por 118. 131 chama save virtual. [Eventos](eventos.csv) cobre os 203 registros de delegados de 184 e 238. [Vínculos](vinculos.csv) cobre 40 propriedades de 205 e 23 de 263. Os [idiomas](idiomas.csv) mantêm os textos originais. Células vazias indicam ausência de texto na chave consultada.

* **Identidade.** 257–259 usam modos 1–3 para substituir referências. As chaves 3015 e 3016 descrevem pesquisa de clube e clube mãe. 264 grava país e data antes de 1233. O validador 249 limita CA e PA a 1–200, 251 limita reputações a 1–10000 e 248 limita os campos humanos e personalidade a 1–20. Os quatro contadores internacionais não têm Validated específico em 238. A tela pessoal híbrida usa 422/423 pelo modelo Player.
* **Personalidade.** 1178 lê S = D(P+204), 653 cria o objeto e 672/673 transferem S+28 a +35. Os oito offsets Coach de personalidade inicializados em Persons não são lidos via ldsfld. O fluxo usa os campos estáticos compartilhados descritos em [Personality](../player/personalidade/README.md). Cópias gerenciadas distintas podem reenviar dados antigos.
* **Contrato.** 1181 obtém R = D(P+160) e C = D(R) se R for válido. 356 pode falhar e 1232 anula Contract. 357 escreve 12 dos 14 campos lidos. 279–281 tratam a página específica. Persistem os riscos de conversão monetária repetida, controles ocultos sujeitos a Parse e bônus por gol sem transferência documentados em [Contract](../player/contrato/README.md). Coach não contém Loan.
* **Relações.** Comum usa o literal +208 em 1232/0106, mesmo existindo OffsetCoachRelationsPTR. H = D(P+208), início D(H+4), quantidade em H+8, registro E a cada oito bytes. O híbrido utiliza 747 por Player. O humano recebe Relations nulo em 020F. 1233 não salva a coleção. 1155, 1152 e 557 chegam a 1332 pela página específica, preservando o byte +5. Ver [Relations](../player/relacoes/README.md).

## 6. Auditoria e limites

|Por build|Leituras|Gravações|Total|
|---|---:|---:|---:|
|Técnico comum|89|79|168|
|Jogador-técnico|89|74|163|
|Treinador humano|88|81|169|
|Total|266|234|500|

A [auditoria](auditoria.csv) soma 1.064 leituras e 936 gravações projetadas. Inclui raízes, contrato carregado e um registro de relação quando disponível, inclusive a rota alternativa de Player. As leituras de pesquisa e strings não são multiplicadas por candidato. A tabela de resolução é complementar e parcialmente sobreposta. As 936 gravações têm leitura associada de mesma largura e endereço relativo. A simetria não comprova o significado nativo do campo. Os auxiliares de escrita têm retorno descartado. Não há transação ou releitura em 1233.

O verificador interpreta 1232, 1233, os resolvedores, 1315 e 1316 com memória artificial e modela os objetos externos. Exercita as 12 combinações de build e subtipo, raiz contratual nula, 664 falhas individuais de escrita direta em Coach e CoachAttributes e 20.480 ciclos de bytes e escalas. O teste de falha simula retorno normal sem alteração do endereço. Não cobre exceções do processo, eventos reais do Windows Forms ou persistência após recarga. Para personalidade, contrato e relações, os testes específicos das etapas anteriores complementam a projeção.

Execute na raiz. A primeira linha requer a distribuição original, a raiz de FM2008.mapping e a imagem nativa fornecida. A segunda usa o inventário local e os CSV publicados.

```sh
python tools/coach.py --original /tmp/ref /tmp/fm --fm evidencia/fm.exe
python tools/verificar_coach.py
```
