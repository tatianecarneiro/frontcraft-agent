# Adaptador para Trae

Para ativar na conversa, substitua `<pasta-frontcraft>` pelo caminho real e peça:
`Use <pasta-frontcraft>/_orchestrator/SKILL.md para esta tarefa.`
Ao configurar instruções persistentes, mantenha esse caminho atualizado e
preserve as regras existentes. Consulte as [convenções de caminhos](../README.md).

O Trae oferece suporte a `SKILL.md` com carregamento sob demanda. O local nativo
das skills de projeto é `.trae/skills/`. Ele também pode importar
`.agents/skills/` quando a opção **Enable .agents skills directory** estiver
ativada. Esta biblioteca usa `_orchestrator/`, `_meta/` e `_skills/` dentro da
pasta escolhida para instalação; portanto, não presuma que essa importação descobrirá o
Frontcraft automaticamente.

Em um projeto que usa Trae, disponibilize o orquestrador front-end canônico pelo
fluxo de skills de projeto aceito pelo Trae ou por um link/wrapper mantido em
`.trae/skills/`. Preserve as instruções canônicas na instalação escolhida. Não crie um
fork nem duplique toda a biblioteca sem uma estratégia de atualização.

Mantenha restrições permanentes específicas do Trae em `.trae/rules/`; elas têm
prioridade sobre as orientações genéricas desta biblioteca. Para MCP, prefira o
fluxo **Settings → MCP** do Trae. Uma configuração de projeto pode ficar em
`.trae/mcp.json`, mas só será carregada depois que o MCP de projeto for ativado
e o workspace for considerado confiável. Use `_meta/mcp-setup` para traduzir e
validar uma configuração existente, em vez de copiar sem análise o JSON de outra
IDE.

O Trae separa skills, rules e ferramentas MCP: use skills para fluxos
contextuais, rules para restrições permanentes e MCP somente quando a tarefa
precisar de um recurso externo ou de execução.
