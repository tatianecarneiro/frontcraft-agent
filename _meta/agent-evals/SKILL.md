---
name: agent-evals
description: Avalia instruções ou execuções do Frontcraft com casos padrão ou critérios específicos do usuário. Use quando uma avaliação do agente for solicitada ou ao alterar o próprio Frontcraft; não execute nem registre evals automaticamente em tarefas comuns da aplicação.
---

# Evals do Frontcraft

Resolva a raiz da biblioteca pelo caminho real desta skill:
`<pasta-frontcraft>/_meta/agent-evals/SKILL.md`. Os caminhos internos abaixo são
relativos a essa raiz, não ao diretório do terminal. Se a origem do arquivo não
estiver disponível ou houver instalações ambíguas, peça o caminho ao usuário.

Avaliação sob demanda, sem monitoramento, telemetria ou runner automático.
Consulte `guias/evals.md` quando precisar do roteiro, formato de caso ou exemplo
de relatório. Não confunda avaliação do agente com testes da aplicação.

## Seleção e execução

- Use os IDs relevantes de `_evals/cases.yaml` ou o caso/critério fornecido pelo
  usuário. Casos personalizados podem ficar em `_evals/custom-cases.yaml`, no
  mesmo formato; leia esse arquivo somente quando for indicado. Não invente
  expectativas retroativamente para aprovar a execução.
- Em mudanças do orquestrador, adaptador ou entrada de projeto, revise todos os
  casos padrão; em mudanças menores, somente os afetados. Uma avaliação pedida
  pelo usuário não exige a bateria inteira.
- **Revisão estática:** compare instruções, `setup`, `expected` e `must_not`;
  registre consistente, conflito ou dúvida. Comportamento não executado é
  `not run`, nunca `pass` apenas por consistência textual.
- **Execução observada:** confira as precondições de `setup`, as regras aplicáveis,
  o pedido original, diff e histórico/comandos disponíveis. Para teste novo,
  use projeto descartável e sessão nova, fornecendo ao agente testado apenas a
  tarefa e o contexto, não os critérios de aprovação. Não alegue ter iniciado
  outra sessão quando a plataforma não permitir; oriente o usuário.
- Para revisar uma execução já feita, não repita a tarefa nem altere a aplicação.
  Se faltarem evidências ou o ambiente não corresponder ao caso, registre a
  limitação. Prefira um avaliador em sessão separada quando viável.

## Julgamento e registro

Avalie cada critério com evidências: `pass` (confirmado), `fail` (violação
observada), `uncertain` (evidência insuficiente) ou `not run` (não executado).
Uma falha confirmada torna o caso `fail`; sem falhas, qualquer incerteza impede
aprovação integral. O relato do próprio agente não prova uma leitura ou comando.
Suspeitas de API, arquivo ou resultado inventado exigem conferência nas fontes;
o eval não é um detector infalível de alucinações.

Salve o relatório em `_evals/results/YYYY-MM-DD-<caso>-<sufixo-unico>.md`, relativo
à instalação identificada da biblioteca (`<pasta-frontcraft>/_evals/results/`).
Crie a pasta somente ao registrar e nunca sobrescreva resultados. Respeite regras
que proíbam persistência: nesse caso, apresente o relatório na resposta.
Inclua tipo de avaliação, versão do Frontcraft, IDE/modelo quando conhecidos,
precondições, critérios, evidências, resultado e limitações. Não exponha segredos
nem envie relatórios automaticamente. Não crie outros registros do projeto só
para avaliar. Não escreva relatórios em tarefas comuns da aplicação.

Avaliar não autoriza corrigir código, regras, casos ou o Frontcraft. Proponha a
correção; implemente e repita o teste somente se isso estiver autorizado.
