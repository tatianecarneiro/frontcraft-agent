---
name: impeccable-refinement
description: Refina uma interface existente quando o usuário pede acabamento (polish), simplificação visual (distill) ou clareza dos textos (clarify). Não acione em correções funcionais, criação de identidade visual, auditoria geral ou mera troca literal de texto.
license: Apache-2.0
---
# Impeccable — refinamento no Frontcraft

Adaptação local Frontcraft, 2026-09-21, de Impeccable (Paul Bakaus), Apache-2.0.
Origem: https://github.com/pbakaus/impeccable/tree/83c2c735777c68e30ea536ab9cc97f7843456945/skill/reference
Alterado: tradução e condensação; escopo sob demanda; removidas chamadas ao engine,
hooks, documentos automáticos, prescrições estéticas rígidas e encadeamento automático.
Licença: ../../../LICENSES/pbakaus--impeccable.txt (a partir de SKILL.md).

## Escolher uma operação

O orquestrador Frontcraft continua coordenando a tarefa. Leia as rules e o alvo.
Selecione somente a referência necessária, sem ler as outras por precaução:

| Necessidade | Referência |
|---|---|
| Acabamento, alinhamento e consistência visual | [polish](references/polish.md) |
| Reduzir ruído e complexidade visual | [distill](references/distill.md) |
| Melhorar rótulos, instruções e mensagens | [clarify](references/clarify.md) |

Uma tarefa composta só combina referências quando houver objetivos distintos
explícitos. Não encadeie polish após distill/clarify automaticamente.
Pedidos apenas de avaliação vão para design-critique; se esta skill for
explicitamente solicitada para análise, apresente recomendações sem editar.
Para nova direção visual, use frontend-design; refinamento posterior só por
necessidade concreta, não como etapa obrigatória. Frameworks continuam regidos
pelas skills respectivas; preserve as referências obrigatórias de Vue.

## Contexto e preservação

Consulte frontcraft-agent/project-info/design.md se existir e for pertinente.
Sem ele, use tokens, estilos, componentes e telas atuais como referência; a
ausência do arquivo não transforma o projeto em novo e não bloqueia a tarefa.
Se as evidências divergem, sinalize; pergunte somente se isso impedir a decisão.
Sem identidade ou interface existente, não invente uma em um pedido de polish:
esclareça o objetivo e encaminhe a direção visual ao fluxo de frontend-design.

Preserve stack, comportamento, conteúdo factual, identidade e tudo fora do alvo.
Não troque fontes, cores ou ícones apenas por serem comuns em interfaces de IA.
Não imponha React, Tailwind, dependências, animações, geração de imagens ou novas
ferramentas. Uma melhoria que exija ampliar escopo deve ser proposta, não aplicada.

## Registros e ferramentas

Não execute instalador, engine, hooks, detector, MCP ou comandos Impeccable.
Esta adaptação contém somente instruções, sem slash commands nativos.
Use validações e ferramentas já disponíveis e autorizadas quando necessárias.
Não crie PRODUCT.md, DESIGN.md na raiz, briefs, glossários ou relatórios extras.
Consulte documentos de produto existentes quando relevantes, sem duplicá-los.

Ajustes locais não exigem documentação. Somente decisões visuais duradouras
podem acionar _meta/design-log, no caminho Frontcraft e sob seu modo:
automatic registra e informa; ask-always aguarda aprovação; manual não grava.
Se o modo não foi definido, pergunte antes de registrar; não bloqueie o ajuste
visual só para obter uma preferência de documentação.

## Verificação e entrega

Inspecione o alvo e os estados afetados com evidências disponíveis; não faça
uma auditoria global. Faça uma rodada de revisão, corrija problemas em lote
dentro do escopo e confirme uma vez. Se persistir um defeito, informe-o, sem
polimento indefinido nem declaração falsa de conclusão.
Execute testes pertinentes quando disponíveis; sem navegador, declare o limite
da verificação visual. Revise o diff e resuma alterações, validação e pendências.
