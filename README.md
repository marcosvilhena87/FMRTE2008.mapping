# FMRTE2008.mapping

Este repositório documenta como o editor [FMRTE2008](https://github.com/marcosvilhena87/FMRTE2008) se organiza internamente e como suas rotinas se relacionam. O executável original é a fonte primária. A reconstrução modernizada e os testes em partidas pertencem a projetos separados.

## Fase 00.1 — Inventário estrutural

[Catálogo de tipos](inventario/tipos.csv) extraído dos metadados CLI de FMRTE.exe sem executar o programa.

- SHA-256 do executável `e7ba25394eb1f69fc73814a4cbe198a45a5681670f7472a07d9ba9f2a0b3fb07`
- Blob Git `2b156045198cc43e6314301a3799ef6d15756a7d`
- 100 registros TypeDef, incluindo `<Module>`, 1.554 Field, 1.421 MethodDef e 301 Property. O CSV distribui campos e métodos por tipo. A associação de propriedades e a hierarquia dos tipos aninhados ainda estão pendentes.

Cada linha identifica o tipo pelo token hexadecimal. Os nomes e namespaces vêm dos metadados. As colunas de início contêm o RID decimal da primeira linha da tabela correspondente, em base 1. A quantidade é a diferença entre inícios consecutivos. Para o último tipo, usa-se o tamanho da tabela mais um. Início vazio indica quantidade zero.

Por exemplo, `FMRTE.GameClasses.Player` (0x0200002F) declara os campos 725–744 e os métodos 717–749. Esses números identificam registros do editor, não endereços da memória do jogo.

## Uso seletivo do FM2008.mapping

Incorporar uma descoberta somente quando ela esclarecer uma questão específica do editor. Registrar a fonte, o símbolo original, a evidência e o limite da conclusão. Distinguir observação direta, inferência e hipótese pendente. Em caso de divergência, preservar o resultado do binário e documentar a diferença.

A [Fase 14.4](https://github.com/marcosvilhena87/FM2008.mapping/blob/main/docs/fase14-4.md) registra o mesmo SHA-256. Seus 1.375 corpos CIL percorridos e 320 campos com prefixo Offset são referências para análise posterior. A contagem de corpos percorridos não equivale à contagem de definições MethodDef.

Consultar a [matriz de 59 cenários](https://github.com/marcosvilhena87/FM2008.mapping/blob/main/docs/auditoria-fase14-1.csv) apenas para localizar rotinas relevantes. Confirmar cada relação nos metadados ou nas instruções CIL antes de atribuir comportamento ao original. Classes auxiliares modernas e resultados de simulações não comprovam a estrutura original.

## Próxima etapa

Mapear propriedades, assinaturas e tipos aninhados. Em seguida, rastrear o carregamento do editor desde o ponto de entrada até a seleção de versão, registrando chamadas e dependências pelos tokens originais.
