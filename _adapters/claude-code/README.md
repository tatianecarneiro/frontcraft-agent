# Adaptador para Claude Code

Para ativar na conversa, substitua `<pasta-frontcraft>` pelo caminho real e peça:
`Use <pasta-frontcraft>/_orchestrator/SKILL.md para esta tarefa.`
Ao configurar instruções persistentes, mantenha esse caminho atualizado e
preserve as regras existentes. Consulte as [convenções de caminhos](../README.md).

Use as skills portáteis sem modificá-las. O [exemplo opcional na documentação](../../guias/operations.md#mcps-opcionais)
utiliza o objeto `mcpServers` e não é
uma configuração ativa. Revise os comandos e mescle somente os servidores
necessários ao `.mcp.json` do projeto de destino, preservando as configurações
existentes.

Não habilite todos os servidores apenas para começar a usar o Frontcraft.
Otimizações específicas do Claude, como um contexto separado para uma auditoria
extensa, são opcionais e nunca devem ser exigidas pelo fluxo central.
