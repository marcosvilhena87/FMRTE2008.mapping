# Fase 11.9 — Encerramento da investigação estática

**Parecer de 29 de dezembro de 2026.** A estrutura e a desassemblagem da imagem identificada podem ser encerradas. A conferência independente não encontrou definição omitida, corpo truncado, divergência de opcode ou operando, nem cláusula de exceção faltante. A interpretação funcional permanece condicionada ao grafo e às evidências disponíveis. O parecer não homologa execução nas quatro builds.

## Escopo e independência

A [revisão-base](https://github.com/marcosvilhena87/FMRTE2008.mapping/tree/86b13743a441ceafdeaa1f0b8fd8276ebaa250c2) tem [591 arquivos](base.csv), 39.079.721 bytes. A conferência incluiu os identificadores de blob da árvore GitHub e o SHA-256 local. Sete cópias de relatórios de trabalho estavam desatualizadas, em Player, Relations, Coach, Club, Nation, League e preferências. Foram reconciliadas com a revisão publicada antes da conferência final. Em particular, 1085/00F2–00F7 atribui a coleção de relações do destino a currentP. Não demonstra cópia das relações da origem para o destino. Nenhum arquivo histórico precisou ser corrigido no repositório.

[Índice das 41 etapas](fases.csv). As fases 00.1 e 00.2 compartilham inventário e índice raiz. As demais têm relatórios próprios. Contagens de pasta direta não devem ser somadas como cobertura funcional. A verificação de integridade percorreu 434 CSVs e 842 referências locais em Markdown da base. Verificou a forma das linhas e a existência dos alvos locais, sem verificar a disponibilidade de links externos ou cada afirmação textual.

O [leitor independente](../tools/auditar_encerramento.py) utiliza a biblioteca padrão e lê diretamente as seções PE32, o cabeçalho CLI, os fluxos de metadados, as tabelas, os cabeçalhos CIL e as seções de exceção. Não importa o leitor nem o desassemblador anteriores. Foi escrito para esta imagem e o subconjunto de instruções encontrado. A independência é de implementação. Não houve segunda equipe ou perícia externa. A interpretação do grafo, das telas e dos mapas nativos reutiliza o acervo anterior.

Fonte primária [FMRTE.exe](https://github.com/marcosvilhena87/FMRTE2008/tree/cac57cad924126c40d4a7afdcc79fb1e4ffe22de), SHA-256 e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07. A regressão usa o [leitor das fases anteriores](https://github.com/marcosvilhena87/FM2008.mapping/tree/30cfda52f251362bbfb769260f285693df70558f/tools) e a imagem fm.exe 52395 de SHA-256 157f484be2ead4ab27006d1002c2c666a7228197b88b14c8d026e76f31b1d62d. Nenhum executável foi incluído na entrega.

## Evidência e confiança

|Nível|Conclusão sustentada|Limite|
|---|---|---|
|A — direta|3.384 definições, 100 tipos, 1.421 métodos, 1.554 campos, 301 propriedades e oito eventos. Titulares, flags, assinaturas binárias de campos, métodos e propriedades, tipos de eventos e acessores foram comparados.|A renderização textual de assinaturas continua dependente da interpretação dos metadados.|
|A — direta|99 relações de herança, cinco implementações de interface e 27 aninhamentos. Entrada CLI no RID 499.|Hierarquia gerenciada distinta da herança múltipla nativa.|
|A — direta|862 cabeçalhos tiny e 513 fat. 251.227 bytes de código, 76.520 instruções, 107 opcodes e 54 cláusulas, sendo 31 catch e 23 finally.|Os hashes por método cobrem o código. Cabeçalhos e cláusulas foram conferidos separadamente.|
|A — direta|20.678 locais de call, callvirt, newobj ou ldftn, 14.219 acessos a campos e 715 inscrições gráficas confrontadas com as instruções.|ldftn carrega endereço. Uma inscrição não garante disparo.|
|B — derivada|1.196 métodos com caminho possível e 225 sem caminho, após recalcular o fecho das arestas habilitadas desde Main.|As regras de vinculação, reflexão, delegados e despacho são as da Fase 11.4.|
|B — derivada|311 pontos funcionais, 29 rotas de página, 82 achados e 40 dependências entre achados.|São classificações do modelo. A cobertura por RID não estabelece completude semântica de cada comando.|
|A/B — por recorte|725 locais de serviço confirmados diretamente. A semântica das bases e a comparação nativa dependem do perfil e das estruturas identificadas.|A regressão da 52395 confere recortes de tabelas e código. As outras imagens não foram examinadas.|
|C — pendente|Efeito real de uma ação, frequência de falhas, concorrência, persistência e funcionamento no Windows.|Exige observação controlada. Não se atribui probabilidade de ocorrência.|

[Conferência por RID](metodos.csv). Os 46 métodos sem código são 40 de runtime e seis importações nativas. Eles têm representação válida nos metadados. Dos 1.375 corpos, 71.993 instruções pertencem a métodos com caminho e 4.527 a métodos sem caminho no modelo global. A Fase 11.3 parte da entrada de cada corpo. A Fase 11.4 parte de Main. Isso explica a diferença entre zero instruções desconectadas dentro dos corpos e 225 métodos sem ativação global demonstrada.

## Revisão transversal e lacunas

|Fases|Resultado de encerramento|Questão aberta|
|---|---|---|
|00.1–00.4 e 11.1–11.3|Inventário e CIL reconciliados. O campo OffsetPlayerNationPtr permanece sem uso direto. Há 28 implementações vazias no grafo.|Significado de membros residuais e ramos não suportados de CustomXmlSerializer em 449, 459 e 472.|
|01–03 e 11.4|A carga ativa parte de 132. 87 continua sem entrada. A busca por diálogo e a principal têm rotas distintas.|Intercalações de 611, recargas, histórico e índices finais. A hipótese de sentinela não foi provada. Language.set_Strings, RID 634, continua condicional.|
|04–04.13 e 05–05.1|A comparação de perfis distingue o desvio de 236 bytes na identidade, o de oito bytes em cinco leituras técnicas e a equivalência de movimentos em O+208 na 52395.|Determinar o objeto clínico em P+48 e os efeitos das guardas. Confirmar o alvo contratual da clonagem, o marcador fixo de empréstimo e as edições com valores distintos.|
|06–08.1|A matriz separa equipe, clube e seleção. N+200 foi associado ao continente. O editor percorre a primeira fase e usa um byte nos dois campos de gols.|Função de N+248, tipo do vetor interpretado como filiações em seleções, fases alternativas, critérios de desempate dependentes do ramo e larguras nas demais imagens.|
|09–10.1|Foram diferenciados controles ocultos, retornos vazios e alterações sem gravação. Dez caminhos monetários chegam à escrita e dois terminam em GoalBonus.|Confirmar comportamento das traduções, opções, recarga, perda de precisão, descarte, bandeja e callbacks durante encerramento.|
|11.5–11.8|463 leituras e 262 gravações reconciliadas. As três chamadas residuais de MemoryFreeze não pertencem aos 262 locais. Todas as 237 referências CIL do catálogo conferem.|Leituras parciais, falhas de gravação e indicação de sucesso exigem validação independente do texto exibido.|

Nenhuma dessas ressalvas motivou alteração do comportamento original. Não foram promovidos a defeitos comprovados os 46 riscos e as 13 limitações. O [catálogo](../inconsistencias/catalogo.csv) também contém 23 divergências demonstradas. A contagem de 311 inclui pontos internos. Os 32 classificados como parciais são uma seleção editorial, não uma contagem independente de todas as funcionalidades incompletas.

## Pendências para validação dinâmica

A [fila por build](pendencias.csv) preserva 82 achados × quatro perfis. Há 325 combinações no escopo e três controles negativos de S10. Não houve execução dinâmica. Das 328 linhas, 261 têm evidência CIL, 16 incluem recorte nativo, 48 aguardam a comparação nativa correspondente e três ficam fora do ramo. Esta divisão reflete o catálogo, sem sugerir que os outros 261 casos já estejam homologados.

1. Confirmar a identidade dos executáveis 44497, 48774 e 52512 antes de transportar conclusões nativas. Repetir os casos comparáveis na 52395 como referência.
2. Validar M01–M06 com falhas simuladas. Distinguir transferência nula, parcial e integral mesmo quando o editor apresenta sucesso.
3. Priorizar P02, A05 e H02. Registrar perfil, origem e destino, guardas, estado inicial e final. Para H02, identificar o objeto antes de concluir sobre dano. Para A05, separar reenvio de alteração efetiva.
4. Em cópias de partida, comparar edição, releitura, recarga da sessão e reabertura após salvamento. Preservar também campos vizinhos e dados da origem. Repetir os casos coletivos, de conversão e de classificação.
5. Exercitar carregamentos sobrepostos, busca, cancelamento, mudança de idioma e fechamento com trabalho pendente. Para cada caso registrar resultado observado, esperado segundo o original, evidência e condição de reprodução. Um caso não disparado permanece inconclusivo.

## Reprodução e controle de qualidade

Os [40 programas de regressão](regressao.csv) terminaram com código zero. A coluna entrada indica o que foi entregue a cada programa. O leitor independente também rejeitou quatro mutações em cópias temporárias, uma troca de opcode, uma de nome de método, uma de limite de exceção e uma de relatório. As cópias não integram o acervo.

Na raiz, execute com Python 3.10 ou superior, sem otimização. O primeiro comando dispensa o leitor das fases anteriores. O segundo reexecuta a regressão e exige os arquivos de configuração e idiomas da distribuição.

```sh
python tools/auditar_encerramento.py DIRETORIO_FMRTE/FMRTE.exe
python tools/regressao_final.py DIRETORIO_FMRTE DIRETORIO_FM_MAPPING CAMINHO_FM_EXE_52395
```

O [manifesto](base.csv) fixa os arquivos da revisão imediatamente anterior. O verificador desconsidera apenas a seção de índice da Fase 11.9 acrescentada ao README raiz. Arquivos novos desta fase ficam fora desse manifesto. Os CSVs gerados são comparados byte a byte. Uma revisão futura que modifique o acervo deve ser auditada separadamente.

**Decisão final.** Encerrar a reconciliação estática da imagem identificada e manter aberta a homologação dinâmica. A futura modernização deve preservar a distinção entre comportamento observado, interpretação estática e mudança deliberada.
