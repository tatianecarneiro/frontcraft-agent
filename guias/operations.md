# Uso e opções

[README](../README.md) · [Skills](skills.md) · [Evals](evals.md)

Consulte apenas a seção necessária. Nenhuma destas opções é requisito adicional
para começar pelo [README](../README.md#-como-usar).

## Local da instalação

A pasta da biblioteca pode ter qualquer nome. Neste guia, `<pasta-frontcraft>`
representa o caminho real escolhido, por exemplo `.agents`,
`.agents/frontcraft` ou `ferramentas/meu-agent`. Substitua esse marcador nos
comandos; ele não é uma variável criada automaticamente.

O agente identifica a raiz pelo caminho do arquivo
`<pasta-frontcraft>/_orchestrator/SKILL.md` que leu, preservando a estrutura
interna. Não use o diretório atual do terminal como prova da instalação. Sem
caminho de origem ou com mais de uma instalação possível, confirme com o usuário.
A descoberta automática e regras de ativação dependem da ferramenta; atualize
essas referências ao mover a biblioteca.

## Pastas e arquivos

| Caminho | Para que serve |
|---|---|
| `_orchestrator/` | Regras de operação e seleção das skills |
| `_skills/` | Skills de domínio e suas referências |
| `_meta/` | Stack, design, auditoria, configuração de MCP e evals |
| `_adapters/` | Integração com a IDE; o agente consulta quando necessário |
| `_evals/cases.yaml` | Casos padrão de avaliação |
| `updates/skills-lock.json` | Origens e adaptações locais |
| `LICENSE`, `LICENSES/` | Licenças, atribuições e `LICENSES/licenses-lock.json` |
| `updates/` | Guia e script de atualização; downloads separados dos arquivos ativos |

## Registros e design

Os registros da aplicação ficam em `frontcraft-agent/`, na raiz do projeto
consumidor, separados da instalação da biblioteca.
Seu README é criado na primeira gravação, preservando um arquivo existente.
Sem registro necessário, não se cria a pasta por precaução.

A stack evolui com fatos confirmados. `design.md` é consultado em trabalho
visual e atualizado somente para decisões duradouras:

| Modo | Comportamento |
|---|---|
| `automatic` | Registra e informa |
| `ask-always` | Propõe e aguarda aprovação |
| `manual` | Sugere, sem gravar |

Se o modo não estiver definido, o agente pergunta antes de registrar.
Sem `design.md`, usa tokens, estilos, componentes e telas existentes;
não inventa identidade. O formato do registro está na
[skill design-log](../_meta/design-log/SKILL.md).

Auditorias completas são solicitadas explicitamente. Relatórios de eval ficam
separados, em `<pasta-frontcraft>/_evals/results/`; não são auditorias da aplicação.

## MCPs opcionais

| Servidor | Uso |
|---|---|
| `ui-ux-suite` | Verificações determinísticas de interface, acessibilidade e design |
| `angular-cli` | Recursos disponíveis na versão de Angular do projeto |
| `vue-docs` | Documentação Vue quando houver dúvida relevante de API/versão |
| `spartan-ui` | Docs, componentes e exemplos do spartan/ui (Angular) |

Use somente servidores necessários, no formato do [adaptador](../_adapters/README.md).
Revise comandos, permissões e versões; mescle configurações sem substituir as
existentes e não configure servidores globalmente por padrão.

**MCP Vue:** o agente explica a necessidade, pergunta se você deseja utilizá-lo
e aguarda aprovação, mesmo se já estiver conectado. Autorização explícita para
a tarefa dispensa repetir a pergunta a cada consulta; um pedido genérico não
autoriza. Configuração também exige aprovação do escopo. Se você recusar,
o agente usa documentação sem MCP quando possível ou informa a limitação.

O exemplo para Claude Code contém `ui-ux-suite`, `angular-cli` e `spartan-ui`, mas não ativa
nenhum servidor sozinho. Os comandos usam `npx -y`: podem baixar e executar
pacotes externos. Revise origem, versão, permissões e necessidade antes de
habilitar. O exemplo não fixa versões (exceto `spartan-ui`, fixado em 1.11.3 após alerta do Snyk) e não garante reprodução exata do ambiente.

```json
{
  "mcpServers": {
    "ui-ux-suite": {
      "command": "npx",
      "args": ["-y", "ui-ux-suite", "--mcp"]
    },
    "angular-cli": {
      "command": "npx",
      "args": ["-y", "@angular/cli", "mcp"]
    },
    "spartan-ui": {
      "command": "npx",
      "args": ["-y", "@spartan-ng/mcp@1.11.3"]
    }
  }
}
```

Este JSON não é universal. Confira suporte e formato atuais ao configurar.
Uma análise manual nunca deve ser apresentada como resultado de ferramenta não executada.

## Refinamento visual com Impeccable

A [adaptação local](../_skills/design/impeccable-refinement/SKILL.md) carrega
somente o procedimento necessário:

| Pedido | Procedimento |
|---|---|
| Acabamento e consistência | `polish` |
| Menos ruído, sem perder funções | `distill` |
| Textos mais claros e factualmente corretos | `clarify` |

Descreva a tarefa normalmente; não é necessário slash command.
Não acompanha correções funcionais por padrão nem encadeia os três procedimentos.
A stack e a identidade são preservadas, inclusive sem `design.md`.

Nova direção visual continua com frontend-design; análise sem edição, com
design-critique. Registros seguem os modos acima. Não inclui instalador, engine,
detector, hooks, modo live ou criação automática de PRODUCT.md/DESIGN.md.
Não impõe dependências, fontes ou animações; as revisões são limitadas ao escopo.

Origem: [Impeccable](https://github.com/pbakaus/impeccable), Paul Bakaus,
[Apache-2.0](../LICENSES/pbakaus--impeccable.txt). A revisão de origem e as
adaptações estão em [`updates/skills-lock.json`](../updates/skills-lock.json).

## Atualizar ou adicionar skills

A atualização é opcional. O script em `updates/` mostra uma prévia ou baixa
candidatos para revisão; não substitui skills ativas nem altera os inventários.
Os downloads ficam em `updates/_downloads/`, criada somente ao baixar.

Veja os requisitos, comandos e a revisão antes de aplicar no
[guia de atualização](../updates/README.md).

Uma nova skill deve cobrir uma lacuna concreta: registre a origem e a licença,
ajuste a matriz de seleção e confira os [evals afetados](evals.md).

## Limites

O foco é front-end; não há cobertura especializada de backend, infraestrutura
ou SEO. Nuxt usa a base Vue e documentação pertinente, sem skill Nuxt dedicada.
A biblioteca não é um kit de componentes nem garante qualidade visual,
compatibilidade universal ou economia medida de tokens.

[Voltar ao README](../README.md)
