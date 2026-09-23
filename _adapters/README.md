# Adaptadores de plataforma

Nos guias, `<pasta-frontcraft>` é o caminho real da biblioteca; `.agents/`
é apenas a localização padrão. A instalação pode ter outro nome se a estrutura
interna for preservada. Aponte a ativação para
`<pasta-frontcraft>/_orchestrator/SKILL.md`; o agente resolve os recursos pela
localização desse arquivo. Isso não garante descoberta automática pela IDE.
Se o caminho não estiver disponível no contexto, o agente deve perguntar.

Os arquivos desta pasta descrevem somente a integração com cada plataforma.
Eles não são skills e não devem ser carregados por precaução. O usuário pode
consultá-los na instalação; o agente deve ler somente o adaptador correspondente
quando a integração ou a configuração de MCP exigir essas instruções.
A fonte portátil de verdade continua sendo `_orchestrator/`, `_meta/` e
`_skills/`.

Escolha apenas o adaptador da ferramenta ativa (`generic`, `claude-code`,
`codex`, `cursor`, `trae`, `vscode` ou `windsurf`). Ele pode descrever
configuração de MCP, descoberta de rules ou isolamento opcional de tarefas.
Não copie campos específicos de uma ferramenta para as skills centrais e não
presuma que uma integração sem suporte impeça o trabalho normal no repositório.
