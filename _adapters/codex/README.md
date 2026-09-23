# Adaptador para Codex

Para ativar na conversa, substitua `<pasta-frontcraft>` pelo caminho real e peça:
`Use <pasta-frontcraft>/_orchestrator/SKILL.md para esta tarefa.`
Ao configurar instruções persistentes, mantenha esse caminho atualizado e
preserve as regras existentes. Consulte as [convenções de caminhos](../README.md).

Mantenha a biblioteca portátil de skills no repositório e disponibilize-a pelo
mecanismo de skills ou instruções de projeto aceito pelo ambiente Codex. Use
`AGENTS.md` para restrições permanentes do projeto e invoque o orquestrador
front-end somente para trabalhos de front-end. Trate ferramentas conectadas e
MCPs como recursos a serem usados quando necessários, não como requisitos para
a tarefa.
