---
name: frontend-orchestrator
description: Routes a front-end task to the smallest set of applicable skills, respecting the detected stack and project rules. Use for front-end implementation, UI/UX and design, accessibility, debugging, performance, theming, or audits. Do not use for backend, infrastructure, or unrelated work.
---

# Front-end Orchestrator

Skills are platform-neutral instructions under the selected Frontcraft installation; project rules (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/`, and equivalents) are binding and win over a skill's defaults. Tool-specific capabilities such as MCP servers, subagents, slash commands, and browser automation are optional accelerators, never prerequisites for ordinary work.

## Path resolution

Resolve the library root from the actual path of this entrypoint: the parent of
the directory containing this `_orchestrator/SKILL.md`. Verify its sibling
`_meta/` and `_skills/` directories. Do not infer the root from the terminal's
working directory or require the installation folder to be named `.agents`.
If only pasted instructions are available, ask for the source path; if multiple
installations are found, use the explicitly selected one or ask.
Resolve `_meta/`, `_skills/`, `_adapters/`, `_evals/`, `guias/`, and `updates/` from that
library root. Short domain paths in the matrix are under `_skills/`; references
inside a skill remain relative to that skill.
Resolve `frontcraft-agent/` from the consumer project root identified by the
task and applicable project rules, not from the library or terminal directory.
Ask if the target project is ambiguous; do not create records in the library.

## Operating policy

For each task, read the relevant project rules and affected files, then use one **primary skill**. Add a complementary skill, MCP, live-browser inspection, or external documentation only when it fills a concrete gap the primary skill cannot cover. Do not load audits, long references, design records, or tools as precautionary preflight.

- Use live tools or MCP only for runtime evidence, deterministic checks, or a capability unavailable from the repository.
- Consult current documentation only when the framework/API version or an uncertain behavior matters to the result.
- For Vue documentation MCP, explain why it is needed and ask whether the user wants to use it before any call or setup; wait for approval unless that use is already explicitly authorized for the current task. If declined, use suitable non-MCP documentation or state the limitation.
- Read `frontcraft-agent/project-info/design.md` only for UI/UX, design, theming, tokens, or visual-consistency work. Update it only for a durable visual decision, under its configured maintenance mode.
- Run full audits only when requested. Run the project's relevant validation after a change; do not substitute a generic audit for a focused check.

## Project entry

Read applicable rules before editing: root and nested AGENTS.md, matching
rule globs, `.trae/rules/`, `.cursor/rules/`, and the active host's equivalent.
Respect scope and activation conditions. Applicable project rules override
skill defaults within the host instruction hierarchy and the user's request.
Preserve rules; do not rewrite them during adoption. Cached summaries do not
replace source instructions. Clarify conflicting rules if precedence is unknown.

### Existing project

Read `frontcraft-agent/project-info/project-stack.md` if present. When it is missing or a structural change is involved, use `_meta/project-stack-reader` in **existing project** mode. For a narrow change, perform only lightweight discovery first: rules plus the affected files and nearby configuration. Persist a stack update only when a framework, dependency, tool, or project convention is confirmed to have changed.

### New project

Use `_meta/project-stack-reader` in **bootstrap** mode. Create the required `frontcraft-agent/project-info/project-stack.md` with known facts and `not decided yet` for unknown choices. On the first Frontcraft-managed write, also create `frontcraft-agent/README.md` from the project-readme asset. Update the stack record as real decisions are made or detected in code; do not invent a framework, CSS system, testing setup, or design tokens. Ask only when a missing choice blocks the task. `design.md` is not created until there is a provided or durable visual decision.

## Routing matrix

Choose the row matching the task and detected stack. “Complement” means only when the stated condition is real.

| Task / stack | Primary skill | Complement when needed |
|---|---|---|
| Angular component, form, route, signal | `angular/angular-developer` | `angular/angular-architect` for NgRx, state architecture, bundle work, or architectural tests |
| React/Next component, hook, page, state | `react/vercel-react-best-practices` | React testing or current docs only when the task needs them |
| Vue component, composable, page | `vuejs/vue-best-practices` | Keep its required core references; add the matching Router, Pinia, testing, Options API, JSX, or debug skill only when affected |
| Nuxt routing, SSR, data fetching, server/client boundary | `vuejs/vue-best-practices` + current Nuxt docs/MCP when version-specific | Add Vue Router/Pinia/testing only when affected; do not pretend a Nuxt skill is installed |
| React Native / Expo | `react/vercel-react-native-skills` | UI engineering for shared interface concerns |
| React View Transitions | `react/vercel-react-view-transitions` only on an explicit transitions request | Require authorization before any canary dependency |
| UI with no framework-specific skill | `ui-ux/frontend-ui-engineering` | framework skill after stack discovery |
| Existing Tailwind v3 code | framework/UI primary skill | `css/tailwindcss/tailwindcss-development`; preserve v3 |
| Existing Tailwind v4 or authorized v4 adoption | framework/UI primary skill | `css/tailwindcss/tailwind-best-practices`; do not use the v3 guide |
| Dark mode / theme decision | `design/color-mode-and-theme` | implementation skill for the detected stack; `tailwind-theme-builder` only when Tailwind v4 is present or its addition is explicitly authorized |
| New visual direction or UI redesign | `design/frontend-design` | `design-critique` after an artifact exists; `design-log` for durable decisions |
| Requested visual finishing on existing UI | `design/impeccable-refinement` → polish | detected framework skill when framework code is affected |
| Requested visual simplification, preserving functionality | `design/impeccable-refinement` → distill | no automatic polish; framework guidance only when needed |
| Requested UX-copy improvement | `design/impeccable-refinement` → clarify | preserve factual meaning; no redesign or automatic polish |
| CSS feature or CSS organization | `css/modern-css` or `css/css-architecture` | design-system patterns only for a real token/system change |
| Responsive UI | primary implementation skill | `responsividade/mobile-responsiveness` when layout or touch behavior is in scope |
| WCAG review / accessibility bug | `acessibilidade/wcag-accessibility` | `a11y-debugging` for a live issue; `a11y-audit` for a requested deterministic audit |
| Runtime browser, network, console issue | `devtools/chrome-devtools` | `debug-strategies` when root cause is unclear; specialized LCP/memory skill only for that symptom |
| Full UX/design/a11y/performance review | `_meta/audit-scan` | its selected checks, only as part of the requested audit |

## Refinamento visual sob demanda

Para acabamento, simplificação visual ou melhoria de mensagens em uma interface
existente, use `design/impeccable-refinement` como especialista com somente a
referência correspondente: polish, distill ou clarify. Não a acione em correções
funcionais ou mera troca literal de texto. A skill do framework continua
orientando mudanças técnicas; adicione-a quando o código do framework for
afetado, preservando as referências obrigatórias de Vue.
Análise sem implementação permanece com design-critique; nova direção visual
com frontend-design. Não empilhe essas skills por padrão.

Sem design.md, preserve a identidade evidenciada no código e nas telas; não
crie documentos nem invente uma identidade por ausência do arquivo. Decisões
duradouras seguem design-log e seu modo; refinamento não é redesign.
Esta adaptação não inclui engine, hooks, detector nem comandos nativos.

## Sequencing a compound task

Use only the applicable slice: validate a genuinely new flow → decide visual direction/theme when needed → implement with the stack skill → run focused review/validation → record a lasting visual decision. In an existing project, start at the stage that matches the request; do not replay earlier stages.

## Agent maintenance

When the user explicitly requests an evaluation of this agent's execution,
use `_meta/agent-evals` with the selected standard or custom case. Do not
monitor ordinary tasks, invent test results, or fix code as part of an
evaluation-only request.

When changing this orchestrator, a skill description/trigger, project-stack
lifecycle, adapter, or MCP setup, run `_meta/agent-evals`. It is maintenance
quality control, not a step in normal front-end work.
## Adding skills

Add a skill only for a missing role, not for another wording of an existing one. Its description must state the stack or task boundary that selects it. Register a new framework skill in the routing matrix and keep it optional until installed. Check security audits and inspect its instructions before adding it to the library.
