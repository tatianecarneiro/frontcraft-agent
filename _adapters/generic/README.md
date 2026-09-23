# Adaptador genérico

Para ativar na conversa, substitua `<pasta-frontcraft>` pelo caminho real e peça:
`Use <pasta-frontcraft>/_orchestrator/SKILL.md para esta tarefa.`
Ao configurar instruções persistentes, mantenha esse caminho atualizado e
preserve as regras existentes. Consulte as [convenções de caminhos](../README.md).

Use este adaptador quando a IDE ou o agente não tiver uma integração dedicada.
Torne a pasta escolhida para o Frontcraft detectável pelo mecanismo de skills ou instruções de
projeto aceito pela ferramenta. Inicie tarefas de front-end por
`_orchestrator/SKILL.md`; as rules do projeto continuam tendo prioridade.
Recursos de MCP e navegador são opcionais.
