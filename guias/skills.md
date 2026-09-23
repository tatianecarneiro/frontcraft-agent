# Catálogo de skills

## `angular/`
| Skill | Fonte | Papel |
|---|---|---|
| `angular-developer` | angular/skills (oficial) | Dev geral: componentes, signals, forms, DI, routing, SSR, a11y |
| `angular-architect` | jeffallan/claude-skills | NgRx, arquitetura de estado, performance, cobertura de testes (descrição de escopo ajustada localmente) |

## `react/`
| Skill | Fonte | Papel |
|---|---|---|
| `vercel-react-best-practices` | vercel-labs/agent-skills | Performance e padrões React/Next |
| `vercel-react-native-skills` | vercel-labs/agent-skills | React Native/Expo |
| `vercel-react-view-transitions` | vercel-labs/agent-skills | View Transitions, somente quando solicitado |

## `vuejs/`
| Skill | Fonte | Papel |
|---|---|---|
| `vue-best-practices` | vuejs-ai/skills | Desenvolvimento Vue 3 e arquitetura base |
| `vue-debug-guides` | vuejs-ai/skills | Debug, warnings e hydration |
| `vue-router-best-practices` | vuejs-ai/skills | Vue Router |
| `vue-pinia-best-practices` | vuejs-ai/skills | Pinia e estado |
| `vue-testing-best-practices` | vuejs-ai/skills | Testes Vue/Vitest/Playwright |
| `vue-options-api-best-practices` | vuejs-ai/skills | Projetos que usam Options API |
| `vue-jsx-best-practices` | vuejs-ai/skills | JSX em Vue |

## `css/`
| Skill | Fonte | Papel |
|---|---|---|
| `modern-css` | moderncss/skills | CSS moderno: `@layer`, `@scope`, container queries, `oklch()`, `light-dark()` e acessibilidade de movimento |
| `css-architecture` | aj-geddes/useful-ai-prompts | Metodologia (BEM, SMACSS, utility-first) |
| `design-system-patterns` | wshobson/agents | Hierarquia de design tokens (primitivo→semântico→componente) |
| `design-tokens` | aboudjem/ui-ux-suite | Extração/auditoria determinística de tokens (precisa `ui-ux-suite`) |
| `type-audit` | aboudjem/ui-ux-suite | Auditoria determinística de tipografia (precisa `ui-ux-suite`) |
| `tailwindcss/tailwind-best-practices` | ofershap/tailwind-best-practices | Tailwind v4; migração somente quando autorizada |
| `tailwindcss/tailwindcss-development` | laravel/boost | Guia Tailwind v3; preserva projetos v3 |

## `design/`
| Skill | Fonte | Papel |
|---|---|---|
| `impeccable-refinement` | pbakaus/impeccable (adaptação local Apache-2.0) | Polish, distill ou clarify sob demanda; sem engine/hooks |
| `frontend-design` | anthropics/skills (oficial) | Direção estética anti-slop |
| `tailwind-theme-builder` | jezweb/claude-skills | Dark mode — implementação Tailwind v4 |
| `color-mode-and-theme` | dembrandt/dembrandt-skills | Dark mode — decisão de produto |
| `design-critique` | anthropics/knowledge-work-plugins (oficial) | Crítica/feedback iterativo |
| `design-score` | aboudjem/ui-ux-suite | Nota objetiva em 12 dimensões (precisa `ui-ux-suite`) |
| `color-audit` | aboudjem/ui-ux-suite | Auditoria determinística de cor/contraste (precisa `ui-ux-suite`) |

## `ui-ux/`
| Skill | Fonte | Papel |
|---|---|---|
| `frontend-ui-engineering` | addyosmani/agent-skills | Build de UI de produção |
| `wireframe-prototyping` | aj-geddes/useful-ai-prompts | Validação de UX antes do código |
| `design-system-governance` | owl-listener/designer-skills | Governança do sistema de design ao longo do tempo |
| `component-audit` | aboudjem/ui-ux-suite | Auditoria determinística de componentes (precisa `ui-ux-suite`) |
| `flow-audit` | aboudjem/ui-ux-suite | Auditoria determinística de fluxo (precisa `ui-ux-suite`) |

## `acessibilidade/`
| Skill | Fonte | Papel |
|---|---|---|
| `web-design-guidelines` | vercel-labs/agent-skills (oficial) | Review amplo design+a11y+UX |
| `wcag-accessibility` | dembrandt/dembrandt-skills | Conformidade técnica WCAG 2.2 AA (inclui teclado) |
| `a11y-debugging` | chromedevtools/chrome-devtools-mcp (oficial Google) | Debug de a11y ao vivo no navegador |
| `a11y-audit` | aboudjem/ui-ux-suite | Auditoria determinística via axe-core (precisa `ui-ux-suite`) |

## `devtools/`
| Skill | Fonte | Papel |
|---|---|---|
| `chrome-devtools` | chromedevtools/chrome-devtools-mcp (oficial Google) | Inspeção/debug ao vivo |
| `debug-optimize-lcp` | chromedevtools/chrome-devtools-mcp (oficial) | Otimização de LCP |
| `memory-leak-debugging` | chromedevtools/chrome-devtools-mcp (oficial) | Vazamento de memória |
| `troubleshooting` | chromedevtools/chrome-devtools-mcp (oficial) | Diagnóstico de falha de conexão/MCP |
| `debug-strategies` | Autoria própria (inspirado no Debug Mode do Kombai) | 11 estratégias sistemáticas pra bug difícil de reproduzir, com disciplina de rastrear+limpar mudanças temporárias |
| `performance-profiler` | onewave-ai/claude-skills | Metodologia de otimização |

## `responsividade/`
| Skill | Fonte | Papel |
|---|---|---|
| `mobile-responsiveness` | hoodini/ai-agents-skills | Breakpoints, mobile-first (agnóstico de framework) |
| `layout-audit` | aboudjem/ui-ux-suite | Auditoria determinística de layout responsivo (precisa `ui-ux-suite`) |

## `find-skills/`
Ferramenta auxiliar (vercel-labs/skills) — busca skills novas no ecossistema
antes de escrever uma do zero.

**Total: 44 skills de domínio + 5 de `_meta` + 1 orquestradora.**


As fontes completas e customizações registradas estão em [skills-lock.json](../updates/skills-lock.json). A presença no catálogo não certifica segurança nem autorização de redistribuição; consulte [licenses-lock.json](../LICENSES/licenses-lock.json) e [`LICENSES/`](../LICENSES/).

[Voltar ao README](../README.md)
