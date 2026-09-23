<div align="center">

<img src="guias/frontcraft-logo.svg" alt="Frontcraft Logo" width="88">

# Frontcraft

### *Front-end Agent*

Desenvolvimento e design com contexto, critério e respeito ao seu projeto.<br>
Comece do zero ou evolua interfaces existentes guiando o agente da sua IDE.

<br>

[![Skills](https://img.shields.io/badge/Skills-44%20de%20dom%C3%ADnio-123B40?style=for-the-badge&labelColor=0c282c)](guias/skills.md)
[![Evals](https://img.shields.io/badge/Evals-25%20casos%20padr%C3%A3o-75D6C0?style=for-the-badge&labelColor=123B40&color=75D6C0)](#-evals-o-agente-seguiu-as-instruções)
[![Status](https://img.shields.io/badge/Vers%C3%A3o-Experimental-F4AE78?style=for-the-badge&labelColor=123B40&color=F4AE78)](#-status-da-versão)
[![Licença](https://img.shields.io/badge/Licen%C3%A7a-MIT-blue?style=for-the-badge&labelColor=123B40&color=75D6C0)](LICENSE)

<br>

[**▶ Como Usar**](#-como-usar) &nbsp;•&nbsp;
[**💬 Exemplos**](#-exemplos-de-pedidos) &nbsp;•&nbsp;
[**⌘ Integrações**](#-integrações) &nbsp;•&nbsp;
[**◇ Skills**](guias/skills.md) &nbsp;•&nbsp;
[**✓ Evals**](#-evals-o-agente-seguiu-as-instruções) &nbsp;•&nbsp;
[**↗ Changelog**](CHANGELOG.md)

</div>

---

## 🧩 O que ele faz

O **Frontcraft** reúne instruções estruturadas, regras e skills especializadas para orientar o agente de IA da sua IDE. Ele não é um executável isolado nem uma IA proprietária: opera de forma transparente através das ferramentas de leitura e edição do próprio agente.

| Área | Escopo & Tecnologias | Como o Frontcraft ajuda |
| :--- | :--- | :--- |
| 💻 **Desenvolvimento** | Angular, React/Next, React Native, Vue, CSS & Tailwind | Aplica boas práticas respeitando a stack atual e suas versões |
| 🎨 **UI/UX & Design** | Direção de arte, temas, tokens, responsividade e a11y | Orienta consistência visual e acessibilidade, preservando os padrões do projeto |
| ✨ **Refinamento** | Impeccable, microinterações, simplificação e UX writing | Eleva o acabamento estético, polimento de texto e microcópia |
| 🛡️ **Qualidade** | Debug metódico, performance, auditorias e evals | Diagnostica causas-raiz e avalia o rigor das respostas do agente |

> 💡 **Contexto sob demanda:** O orquestrador carrega apenas a skill principal e complementos estritamente necessários para a tarefa em andamento. Referências obrigatórias continuam sendo cumpridas rigorosamente.

---

## 🚀 Como usar

```
┌───────────────────────────┐       ┌───────────────────────────┐       ┌───────────────────────────┐
│ 1. Copiar para o projeto  │  ──>  │ 2. Enviar primeira tarefa │  ──>  │   3. Conferir resultado   │
└───────────────────────────┘       └───────────────────────────┘       └───────────────────────────┘
```

### 1️⃣ Passo 1 — Copie para o projeto

Copie o conteúdo desta pasta para `.agents/` na raiz do seu projeto de desenvolvimento.

Se optar por mesclar com uma `.agents/` existente, preserve as regras e customizações do projeto; não sobrescreva arquivos sem revisá-los.

As árvores abaixo mostram todas as pastas e arquivos da raiz da biblioteca. Copie também o conteúdo completo das subpastas, incluindo referências, documentação e licenças.

**Instalação padrão** — conteúdo direto em `.agents/`:
```
seu-projeto/
└── .agents/
    ├── _orchestrator/
    │   └── SKILL.md        ← ponto de entrada
    ├── _skills/
    ├── _meta/
    ├── _adapters/
    ├── _evals/
    ├── guias/
    │   ├── evals.md
    │   ├── frontcraft-logo.svg
    │   ├── operations.md
    │   └── skills.md
    ├── LICENSES/          ← textos de licença e licenses-lock.json
    ├── updates/
    │   ├── README.md
    │   ├── update-all.ps1
    │   └── skills-lock.json
    ├── .gitignore
    ├── CHANGELOG.md
    ├── LICENSE
    └── README.md
```

**Instalação isolada** — se já existir uma `.agents/` e você não quiser mesclar:
```
seu-projeto/
└── .agents/
    └── frontcraft/         ← nome que preferir
        ├── _orchestrator/
        │   └── SKILL.md    ← ponto de entrada alternativo
        ├── _skills/
        ├── _meta/
        ├── _adapters/
        ├── _evals/
        ├── guias/
        │   ├── evals.md
        │   ├── frontcraft-logo.svg
        │   ├── operations.md
        │   └── skills.md
        ├── LICENSES/          ← textos de licença e licenses-lock.json
        ├── updates/
        │   ├── README.md
        │   ├── update-all.ps1
        │   └── skills-lock.json
        ├── .gitignore
        ├── CHANGELOG.md
        ├── LICENSE
        └── README.md
```

> 💡 O agente identifica a biblioteca pelo caminho exato do `SKILL.md` que você indicar no prompt. Se o caminho não estiver claro, ele pergunta qual usar.  
> *Nota: Este README pertence ao Frontcraft e não substitui o README principal da sua aplicação.*

---

### 2️⃣ Passo 2 — Envie sua primeira tarefa

Abra o chat do agente na sua IDE (Cursor, VS Code, Windsurf, Claude Code, etc.) e utilize o prompt de ativação. Substitua `<pasta-frontcraft>` pelo caminho real da biblioteca, como `.agents`, `.agents/frontcraft` ou `ferramentas/meu-agent`:

```text
Use <pasta-frontcraft>/_orchestrator/SKILL.md.
Leia as regras aplicáveis, respeite a stack e carregue somente as skills
necessárias e suas referências obrigatórias.
Minha tarefa é: [descreva o que precisa].
```

---

### 3️⃣ Passo 3 — Confira o resultado

Verifique se o agente seguiu as instruções fornecidas, respeitou as regras do projeto e aplicou as validações necessárias.  
Para configurar uma ativação persistente quando sua ferramenta permitir, consulte o [adaptador da sua ferramenta](#-integrações).

> ✨ **Sem instalação extra:** O Frontcraft não requer Node.js, compilação ou servidores MCP para iniciar. Ele funciona diretamente sobre as capacidades nativas do agente.

---

## 💬 Exemplos de pedidos

Use estes formatos de solicitação após a ativação do orquestrador:

### 🌱 1. Começar um projeto do zero
> Útil para registrar a fundação tecnológica de forma consciente, evitando dependências arbitrárias.

```text
Estamos começando um projeto do zero: [ideia e restrições].
Registre a stack conhecida e deixe escolhas não tomadas como pendentes.
Não adicione frameworks ou dependências sem uma decisão autorizada.
```

---

### 🎨 2. Refinar uma interface existente
> Útil para melhorar acabamento, espaçamento e hierarquia sem quebrar a identidade visual.

```text
Refine esta tela: [caminho ou descrição].
Melhore hierarquia, espaçamento e clareza sem mudar a identidade visual,
remover funções ou trocar a stack.
```

---

### ⚙️ 3. Desenvolver, corrigir ou investigar

| Finalidade | Exemplo de comando |
| :--- | :--- |
| 🪄 **Novo Componente** | `Crie este componente seguindo rigorosamente os padrões já existentes no projeto.` |
| 🐛 **Correção de Bug** | `Investigue e corrija este erro: [comportamento observado e contexto do erro].` |
| 🔍 **Auditoria Geral** | `Faça uma auditoria de UX, design, acessibilidade, performance e responsividade. Registre evidências e limitações técnicas.` |

---

## 🔌 Integrações

Orientações de integração com a sua ferramenta preferida. A referência explícita ao arquivo do orquestrador é o ponto de partida:

| Ambiente / IDE | Guia de Configuração | Tipo de Ativação |
| :--- | :---: | :--- |
| 🟣 **Claude Code** | [`_adapters/claude-code`](_adapters/claude-code/README.md) | Prompt inicial com o caminho do orquestrador |
| 🟢 **Codex** | [`_adapters/codex`](_adapters/codex/README.md) | Instruções do projeto / prompt inicial |
| ⚡ **Cursor** | [`_adapters/cursor`](_adapters/cursor/README.md) | Regras em `.cursor/rules/` / prompt inicial |
| 🌊 **Trae** | [`_adapters/trae`](_adapters/trae/README.md) | Skills de projeto / prompt inicial |
| 🔷 **VS Code** | [`_adapters/vscode`](_adapters/vscode/README.md) | Chat / instruções personalizadas |
| 💨 **Windsurf** | [`_adapters/windsurf`](_adapters/windsurf/README.md) | Regras do projeto / prompt inicial |
| 🧩 **Outras ferramentas** | [`_adapters/generic`](_adapters/generic/README.md) | Invocação manual agnóstica |

> 📌 **Importante:** Os adaptadores são **guias de ativação**, não instaladores automáticos.  
> Se o agente não encontrar as instruções, confira o caminho real e a permissão de leitura sobre `<pasta-frontcraft>/_orchestrator/SKILL.md`. A descoberta automática depende da ferramenta; mudar a pasta pode exigir atualizar suas regras de ativação.

> 🔌 **MCPs são opcionais:** Servidores MCP só devem ser configurados se houver real necessidade no seu fluxo. Consulte [MCPs Opcionais](guias/operations.md#mcps-opcionais) para mais detalhes.

---

## 📁 O que fica salvo no projeto

O Frontcraft registra dados conforme a necessidade da tarefa e as regras do projeto. `frontcraft-agent/` fica na raiz do projeto consumidor, independentemente do nome da pasta de instalação:

| Arquivo / Pasta | Finalidade | Quando é criado |
| :--- | :--- | :--- |
| `frontcraft-agent/README.md` | Identifica a pasta de metadados do agente | Na primeira gravação de registro |
| `frontcraft-agent/project-info/project-stack.md` | Registra frameworks, bibliotecas e decisões de arquitetura | Conforme a stack for decidida |
| `frontcraft-agent/project-info/design.md` | Guarda tokens visuais, paletas e decisões de design | Conforme o [modo de design](guias/operations.md#registros-e-design) adotado |
| `frontcraft-agent/auditoria/YYYY-MM-DD.md` | Armazena relatório formal de auditoria com evidências | Somente quando solicitado |
| `<pasta-frontcraft>/_evals/results/*.md` | Registra critérios, evidências, resultado e limitações do eval | Ao registrar uma avaliação solicitada ou de manutenção |

---

## ✅ Evals: o agente seguiu as instruções?

A avaliação do agente compara a execução com critérios definidos, usando as evidências disponíveis. Pode abranger um caso ou uma seleção de casos:

```
┌─────────────────┐       ┌─────────────────┐       ┌─────────────────┐
│  25 Casos Base  │  ──>  │ Bateria de Eval │  ──>  │    Relatório    │
│ (ou customizado)│       │  (Sob demanda)  │       │ com Evidências  │
└─────────────────┘       └─────────────────┘       └─────────────────┘
```

- **Para que serve:** Verifica critérios com base no pedido, nas alterações e no histórico disponível. Registra aprovação, falha, incerteza ou não execução; não atribui uma nota numérica padronizada. A IA avaliadora também pode errar.
- **O que não faz:** Não monitora conversas em segundo plano, não corrige código durante uma avaliação e não substitui testes da aplicação. O relatório só é gravado quando as regras permitem.

<br>

<div align="center">

[![Ver Guia de Evals](https://img.shields.io/badge/Acessar_Documenta%C3%A7%C3%A3o-Guia_Completo_de_Evals-123B40?style=for-the-badge&logo=target&logoColor=75D6C0)](guias/evals.md)

</div>

---

## 🔬 Status da versão

> 🧪 **Projeto em fase experimental:** As integrações documentadas orientam a configuração, mas o comportamento varia conforme a IDE e o modelo de LLM. A compatibilidade ainda não foi validada de forma abrangente.

| Verificação | Situação |
| :--- | :--- |
| **Estrutura dos arquivos e consistência das instruções** | ✅ **Verificadas** |
| **Medição de consumo de tokens e qualidade visual** | ⏳ Ainda não realizada |
| **Automatização dos evals** | 📋 Planejada para versão futura |

---

## 📚 Explore quando precisar

Consulte a documentação aprofundada sempre que quiser explorar recursos avançados:

| Documento | Assuntos abordados |
| :--- | :--- |
| 📖 [**Operações & Uso Geral**](guias/operations.md) | Modos de design, servidores MCP e Impeccable |
| 🔄 [**Atualização de Skills**](updates/README.md) | Prévia, downloads, revisão e aplicação manual |
| 🗂️ [**Catálogo de Skills**](guias/skills.md) | Relação detalhada das 44 skills de domínio disponíveis |
| 🎯 [**Guia de Evals**](guias/evals.md) | Execução sob demanda, criação de casos de teste e interpretação de relatórios |
| 📜 [**Changelog**](CHANGELOG.md) | Histórico de lançamentos, mudanças e versões |

---

## 📜 Licenças e Atribuições

- O código e a estrutura original do **Frontcraft** são distribuídos sob a licença [MIT](LICENSE).
- Skills, heurísticas e componentes de terceiros mantêm suas respectivas licenças e avisos de direitos autorais originais em [LICENSES/](LICENSES/) e no inventário detalhado [licenses-lock.json](LICENSES/licenses-lock.json).

---

<div align="center">

<br>

[**↑ Voltar ao topo**](#frontcraft)

<br>

</div>
