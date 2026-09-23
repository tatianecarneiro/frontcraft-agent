# Adaptador para VS Code / Copilot

Para ativar na conversa, substitua `<pasta-frontcraft>` pelo caminho real e peça:
`Use <pasta-frontcraft>/_orchestrator/SKILL.md para esta tarefa.`
Ao configurar instruções persistentes, mantenha esse caminho atualizado e
preserve as regras existentes. Consulte as [convenções de caminhos](../README.md).

Use as skills portáteis pelo mecanismo de personalização de agentes ou instruções
de projeto aceito pelo VS Code. Configure os servidores MCP do workspace em
`.vscode/mcp.json`; o schema atual usa `servers`, não `mcpServers`.

Para portabilidade com o Copilot Agent Host, o VS Code também aceita um
`.mcp.json` no workspace ou `~/.copilot/mcp-config.json` no usuário. Confirme
qual host está ativo antes de gravar a configuração e nunca fixe credenciais
diretamente no arquivo.
