# Fase 09 — Configurações, idiomas e preferências globais

A configuração ativa é AppConfig._Conf. Confirmar altera esse objeto antes de escrever o arquivo. O formulário principal descarta as páginas abertas e carrega o idioma com o objeto em memória. A confirmação não garante que o próximo início reproduzirá o estado atual.

## Auditoria e reprodução

Fonte primária [FMRTE.exe original](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`. Os dois XML de idioma são da distribuição original. Do [FM2008.mapping](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) foram usados somente o leitor CIL e suas dependências. O editor e seus arquivos de configuração não foram modificados.

O [config.xml distribuído](https://github.com/marcosvilhena87/FMRTE2008/blob/cac57cad924126c40d4a7afdcc79fb1e4ffe22de/config.xml) tem blob Git 0592c3e7f58922f64d6c48205ade2f524d731505. O gerador valida os três XML e compara posição, opcode e operando de todas as 76.520 instruções do inventário com o executável. As matrizes específicas incluem 143 membros em nove tipos, 99 métodos centrais, 249 métodos de integração e 18.653 instruções. A numeração RID é decimal e IL hexadecimal.

|Evidência|Como consultar|
|---|---|
|[Inventário](inventario.csv) e [constantes](constantes.csv)|Tipos, membros, assinaturas, acessos e valores extraídos da tabela Constant|
|[Métodos](metodos.csv)|Localizar cada RID em [0](cil0.csv), [1](cil1.csv), [2](cil2.csv), [3](cil3.csv) ou [4](cil4.csv)|
|[Referências](referencias.csv), [chamadas](chamadas.csv) e [exceções](excecoes.csv)|Consumidores externos ao núcleo, destinos MethodDef, blocos protegidos e handlers|
|[Integrações](integracoes.csv) e [preferências](preferencias.csv)|Contagem por método e instruções de acesso ao objeto Config|
|[Idiomas](idiomas.csv), [consultas](consultas.csv), [controles](controles.csv) e [setString](setString.csv)|Valores XML, ordem em cada arquivo, consultas, nomes elegíveis e rotinas de preenchimento|
|[Moedas](moedas.csv) e [escalas](escalas.csv)|Sentido de cada conversão e operador de cada acessor|

Os blocos CIL registram sucessores na última instrução. A coluna listagem dos controles remete a [cil/listagens](../cil/listagens). Referências diretas não garantem execução. Reflexão, eventos e despacho virtual exigem seguir os caminhos abaixo.

## 09.1 e 09.2 — Estado inicial e arquivo

[Configuração por propriedade](config.csv). A raiz é Config com className FM_Editor.Config. São quatro elementos filhos, sem seção por build.

|Elemento|Tipo|Config 641|XML distribuído|Acessores|
|---|---|---|---|---|
|LangFile|string|vazio|english.xml|642–643|
|Currency|GameCurrencies|Euro (0)|Pound (1)|644–645|
|Debug|bool|False|False|646–647|
|AttributesRangeMultiplier|Byte|5|5|648–649|

640 cria Config e fixa config.xml. 86/0007 chama 113 → 638. O caminho parte de CurrentDirectory. Se o arquivo faltar, 638 retorna falso sem substituição. Se existe, cria outro Config em 001B e o instala em 0020 antes de abrir o XmlTextReader e chamar 651 em 0045. Valores omitidos partem do construtor. Uma falha pode deixar estado parcial, mostra mensagem de erro de idioma e retorna falso. 113/0005 descarta o resultado. 86/000D prossegue para 115. Não há criação automática de config.xml nesse caminho.

Settings (1163–1165) expõe defaultInstance sincronizada via ApplicationSettingsBase.Synchronized. Nenhuma referência CIL direta a get_Default foi encontrada. Os acessos das quatro preferências convergem em AppConfig, inclusive em formulários de entidades.

## 09.3 — Serialização e persistência

|RIDs|Papel e caminho observado|
|---|---|
|426–434, 481|CDataStorage e Method começam em zero. IgnoreWarnings e IncludeClassNameAttribute começam ativos. Shallow=0 usa BindingFlags 20, instância pública. Deep=1 acrescenta 32, membros não públicos. Não foram encontradas chamadas aos setters dessas opções.|
|435–439, 465–469|Leitores, raiz, atributos e avanço entre nós. 651 e 636 instanciam o serializador e chamam 435, descartando o retorno. 650 e 635 retornam esquema nulo.|
|447–449|435/015C e 0166 percorre campos e propriedades. 448/002E compara nomes ignorando caixa. 448/00C8 usa Enum.Parse(Type,string) sem opção para ignorar caixa. 0105 encaminha escalares a 476.|
|450–453, 460–464|Dimensões, índices e vetores. São capacidades do serializador. Os quatro valores de Config são escalares.|
|470–476|Classificação de tipos, criação e conversões. 473 captura falhas de instanciação. 476 verifica CanWrite e converte, entre outros, Boolean e Byte. O setter 649 não restringe a 1 ou 5.|
|449, 477–480|Limpa a coleção, lê atributos de DictionaryEntry, recorre a 435 e tenta Add, Enqueue ou Push por reflexão. A propriedade Language.Strings usa SortedList.|
|440–446, 454–459|Escrita de documento, arquivo, texto, classe, chave, campos e propriedades. 457 aplica Trim antes de WriteString ou WriteCData. 459 distingue escalares, enumerações, vetores e coleções.|

639/0023 chama 442 com sobrescrita ativa. 442/000B exclui o arquivo anterior antes de serializar em 001A. Verifica novamente se o destino existe e só escreve quando ausente. 443 → 444 → 445 → 446 produz o texto para StreamWriter. Não há arquivo temporário, restauração ou releitura de verificação. Uma falha após Delete pode perder a cópia anterior.

639/0028–0047 cria ainda StringBuilder, StringWriter e XmlTextWriter, chama 652 e fecha o escritor. Essa segunda serialização é em memória. Se falhar, 639 pode indicar falha mesmo depois da escrita em disco. O catch começa em 0051. O leitor de 638 fecha no caminho normal, sem finally para fechamento em exceção.

## 09.4 e 09.5 — Idiomas

623 concatena o diretório corrente, Languages e o arquivo. Ausência retorna falso sem substituir o idioma. Com arquivo presente, instala Language antes de ler, de modo que XML inválido pode deixar a coleção vazia ou parcial. 625 propaga o resultado. 115 só percorre controles se a troca tiver sucesso. Atualiza explicitamente menuItemOptions e menuCurrentPerson e limpa btnClearList. Não tenta um segundo idioma.

630 cria nome vazio e SortedList. 634 clona a coleção recebida. 627 inicializa sob demanda por 626, procura a chave e devolve texto vazio se ausente. 628 remove e reinsere quando a chave existe. Há 80 chamadas a 628 em 222 e 268, ambos sem chamador direto identificado. 624 também não tem chamador direto. Ele altera o nome da instância compartilhada e grava no diretório corrente com sufixo .xml, fora da pasta usada por 623.

|Resultado da auditoria|Quantidade|
|---|---:|
|Chaves distintas na união|550|
|Português / inglês|544 / 546|
|Comuns / exclusivas PT / exclusivas EN|540 / 4 / 6|
|Textos exatamente iguais nas duas línguas|189|
|Consultas literais / chaves literais distintas|360 / 292|
|Consulta por nome de controle|1 local em 114/0046|
|Nomes candidatos presentes nos XML|234 chaves em pelo menos um idioma|

O índice zero na matriz significa ausência. Foram preservados espaços externos dos valores XML decodificados. Não há chaves repetidas dentro de cada arquivo. As exclusivas PT são chave vazia, 0107, 6019 e btnPlayerTransfer. As exclusivas EN são btnClearList, tabPagNations, tabPagPlContract, tabPagPlayers, tabPage1 e tabPage13.

* 553/01F1–020D testa o nome contra um espaço e usa 6019 para txtPlayerName. É a única chave literal ausente em inglês. Em português exibe “Pessoa desconhecida”. Em inglês 627 devolve vazio.
* 114 percorre filhos recursivamente e traduz Label, Button e TabPage por Name se o resultado for diferente de vazio. Portanto, um texto anterior pode permanecer. Os 334 vínculos candidatos por tipo declarado não provam que um controle foi visitado. Há 28 chaves sem correspondência literal ou candidata nesse levantamento.
* label1 de 63/03BD conserva “Valor dos Atributos:” nesse fluxo. A caixa de depuração não integra os três tipos. Os intervalos de 65 também são literais. A versão portuguesa contém textos em inglês, por exemplo 2063, label58 e label63. Igualdade de texto, por si só, não determina erro.
* No erro de versão, 132/0096 e 00B7 repetem 0001, apesar da existência de 0002. O RID 87 também repete 0001. Somente 132 tem inscrição identificada no formulário principal.

## 09.6 — Conversões monetárias

1101 inicializa 1,45 para Euro (0) e 1,93 para Dollar (2). Pound (1) é a base. 1093/1094 multiplicam, 1095/1096 dividem. Na sequência aparecem Math.Round(Double) e conv.i4. Os valores são constantes históricas do editor.

|Área|Exibir → salvar|Campos|Operação de retorno para euro e dólar|
|---|---|---:|---|
|Filiações|215 → 217|1|Divisão do pagamento anual|
|Contrato e empréstimo|279 → 281|6|Multiplicação novamente|
|Jogador|422 → 423|2|Divisão do valor e preço pedido|
|Clube|577 → 578|5|Divisão de saldo, orçamento restante, transferências, salários e gasto salarial|

A [auditoria da Fase 09.1](consolidacao/README.md) confirmou dez caminhos de escrita entre as doze reconversões. As duas de GoalBonus ficam no objeto gerenciado.

Dos 56 locais de conversão, 12 em 281 reaplicam a conversão de exibição. Afetam bônus de participação, jogo sem sofrer gols, gol, salário contratual, preço acordado e salário do empréstimo. Exemplo aritmético para 10.000 libras sem edição do valor exibido. Em euros, 14.500 → 21.025. Em dólares, 19.300 → 37.249. O resultado indica o valor encaminhado ao setter quando o ramo é atingido. Persistência em partida não foi testada. 244 e 403 apenas informam a moeda via chave 1001.

## 09.7 — Escala e depuração

152 leituras do multiplicador incluem 138 acessores e 14 usos de interface. Os 54 pares de PlayerAttributes (846–953) e 15 de CoachAttributes (1260–1261 e 1286–1313) dividem na leitura e multiplicam na escrita, seguidos de conv.u1. Não se deve aplicar a escala aos 40 atributos técnicos indistintamente. O caminho de personalidade e posições não consulta diretamente 648.

* Fator 5 seleciona 1 a 20 e fator 1 seleciona 1 a 100. Um valor interno 99 lido com fator 5 produz 19. Se o setter receber 19, produz 95. A perda depende da reescrita. Fator zero vindo do XML pode produzir divisão por zero.
* 187/1115 mostram 100 dividido pelo fator. 189/1117 limitam a 1–100 apenas para fator 1 e a 1–20 nos demais casos. Entrada inválida vira 1. 191/1119 ajustam limiares de cor. Um fator externo como 2 pode exibir limite 50 e validar até 20.
* 1121 percorre caixas e chama WriteValue. 1122 incrementa ou reduz os textos. 1124 diferencia jogador comum e híbrido para CA e PA. As cinco primeiras predefinições abaixo também atribuem 1 à propensão a lesões.

|RID|Fator 1|Fator 5|CA / PA|
|---|---:|---:|---|
|1123|100|20|200 / 200|
|1125|80|16|160 / 190|
|1126|70|14|140 / 170|
|1127|60|12|120 / 150|
|1128|50|10|100 / 130|
|1129|25|5|50 / 100|
|1130|5|1|1 / 50|

As oito leituras de Debug estão em 65/0027, 66/0117, 87/0005, 132/0012, 1345 e 1347 em 0031 e 0077. Controlam o estado da opção, a mensagem externa de enumeração e cronômetros totalTime, memLoadTime e dbLoadTime. 84/199C vincula 132. 1341 e 1342 referenciam os dois scanners. Não foi identificada saída persistente desses cronômetros por esse fluxo. As mensagens de falha de 623, 638 e 639 independem de Debug.

## 09.8 — Confirmação, cancelamento e recarga

1. 84/0925 vincula 168. Este constrói 64 → 63, traduz por 114 e chama ShowDialog. 63 instala os handlers de Load, OK, Cancelar, troca de idioma e depuração. 70 e 71 apenas retornam.
2. 65 usa 0010, chama 66 e 67, lê Debug e monta os intervalos. 67 usa Enum.GetValues. 66 enumera a pasta duas vezes, dimensiona files com todos os arquivos e preenche apenas para extensão .xml comparada literalmente. A ordem não é fixada. Um erro interno de leitura mostra mensagem e ainda alcança a inclusão do nome. Não há Close explícito em 66.
3. 66/0108–010C compara o índice com comprimento menos um usando blt. O último índice físico é excluído da pré-seleção. Em uma pasta com um único XML o laço não testa o arquivo. Arquivos extras podem deixar posições nulas.
4. 68 altera moeda em 0015, idioma em 0031, debug em 0046 e escala em 005F ou 006C. Se SelectedIndex for −1, ldelem.ref em 0030 pode falhar depois da alteração de moeda. Não há catch local. A seleção real depende do estado do ComboBox.
5. 68/0071 chama saveConfig e 0076 descarta o resultado. 0079 confirma mesmo com retorno falso. 168/003B descarta controles em ordem inversa, limpa a coleção, chama Collect e em 005E recarrega somente o idioma. Não chama 638 novamente. Alterações pendentes dos controles podem ser perdidas.
6. 69 devolve Cancel e não grava preferências. 168 salta para descarte da janela. Não há mecanismo de reversão de mutações parciais anteriores.

## 09.9 — Integrações e limites

O controle comum 7 delega a 114. Há rotas específicas para comissão técnica (186/261), contratos (270), posições (373), pessoa (420), clube (565), clonagem (1082), atributos (1114), elencos (1140), relações (1153), nações (1160) e classificação (233). A grade de classificação usa 8500–8508. Movimentos preferidos usam 17 e insatisfações usam 269. Esses vínculos de idioma não demonstram conversão monetária ou aplicação de escala. Não há escolha de build nos acessores de configuração. As quatro builds compartilham o CIL do editor.

Na raiz, sem otimização do Python, use os diretórios das fontes identificadas acima.

```sh
python tools/preferencias.py /caminho/FMRTE2008 /caminho/FM2008.mapping
python tools/verificar_preferencias.py /caminho/FMRTE2008 /caminho/FM2008.mapping
python tools/verificar_preferencias.py
```

O [gerador](../tools/preferencias.py) usa a distribuição intacta. O [verificador](../tools/verificar_preferencias.py) regenera os CSV em diretório temporário, interpreta parcialmente 68 e 69 com controles simulados e testa caminhos de conversão. Sem argumentos, verifica as matrizes locais sem reabrir a distribuição. Não houve execução de WinForms, teste de falhas reais de disco, inspeção visual dos controles ou edição de partidas. As divergências ficam documentadas para a modernização.
