# Adaptador para Cursor

Para ativar na conversa, substitua `<pasta-frontcraft>` pelo caminho real e peça:
`Use <pasta-frontcraft>/_orchestrator/SKILL.md para esta tarefa.`
Ao configurar instruções persistentes, mantenha esse caminho atualizado e
preserve as regras existentes. Consulte as [convenções de caminhos](../README.md).

Use as skills portáteis sem modificá-las e mantenha as rules do projeto em
`.cursor/rules/` quando forem necessárias regras específicas do Cursor.
Configure os servidores MCP do projeto em `.cursor/mcp.json` usando o schema
`mcpServers` do Cursor. Use a configuração global do Cursor somente quando o
servidor precisar valer para todos os projetos. Não copie o `.mcp.json` do
Claude sem análise: mescle ou traduza a definição do servidor.
