# Changelog — Frontcraft

### Recursos

- 44 skills de domínio para desenvolvimento front-end, UI/UX, design,
  acessibilidade, responsividade, depuração e performance.
- Orquestração que respeita as rules e a stack, selecionando somente as skills
  necessárias e suas referências obrigatórias.
- Projetos novos com registro incremental da stack, sem inventar decisões;
  projetos existentes com descoberta proporcional à tarefa.
- Adaptadores em PT-BR para Claude Code, Codex, Cursor, Trae, VS Code,
  Windsurf e outras ferramentas.
- Impeccable adaptado para `polish`, `distill` e `clarify` sob demanda,
  preservando a identidade mesmo sem `design.md`, sem engine ou hooks.
- 25 casos de eval para avaliação solicitada e manutenção do agente, com
  suporte a critérios personalizados e relatórios baseados em evidências.
- Atualizador PowerShell com prévia e download de candidatos, sem substituir
  skills ativas; a adaptação Impeccable exige revisão manual.

### Organização e documentação

- Guias de uso, evals e testes mais diretos, com exemplos de casos e relatórios.
- Registros de stack, design e auditoria reunidos em `frontcraft-agent/`;
  relatórios de eval separados em `<pasta-frontcraft>/_evals/results/`.
- Gravação de design nos modos `automatic`, `ask-always` e `manual`.
- Aprovação explícita antes de usar ou configurar o MCP de documentação Vue.

### Revisão do pacote para publicação

- Apresentação padronizada como **Frontcraft — Front-end Agent**; a skill de
  avaliação passa a ser `_meta/agent-evals/SKILL.md`.
- Instalação com nome de pasta livre: recursos resolvidos a partir do caminho
  real do arquivo de entrada, sem depender do diretório atual do terminal.
- Guia avançado de testes entre IDEs retirado do pacote; guia prático e casos
  de eval mantidos.
- Configuração MCP respeita o formato da plataforma; alternativas por CLI
  não dispensam autorização.
- Hashes locais das skills ajustadas atualizados após a revisão.

### Organização dos guias e da atualização

- Documentação reunida em `guias/`, com referências internas ajustadas.
- Atualizador, inventário de skills e instruções de atualização reunidos em
  `updates/`; downloads temporários ficam em `updates/_downloads/`.
- Inventário de licenças movido para `LICENSES/licenses-lock.json`.
- A atualização continua opcional e manual após revisão; o script não
  substitui skills ativas nem altera inventários automaticamente.

### Validação e limites

- Checks estruturais e revisão estática das instruções realizados.
- A bateria comportamental completa entre IDEs/modelos ainda não foi executada.
- Sem medição comparativa de qualidade visual ou economia de tokens.
- Evals são sob demanda: não monitoram tarefas nem substituem testes da aplicação.
