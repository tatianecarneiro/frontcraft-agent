---
name: audit-scan
description: Runs a full sweep of an existing project across UX/UI, accessibility, design, performance, and responsiveness by coordinating the library's existing specialized skills — both LLM-judgment skills and, when the ui-ux-suite MCP/CLI is available, deterministic checks (axe-core, Lighthouse, pixelmatch) — and saves a single dated report to frontcraft-agent/auditoria/ in the project root. Use when the user asks for a general health check, audit, "what needs improving", or a scan of the whole project across these dimensions. Do NOT use for a single-dimension check (e.g. only accessibility) — call that domain's skill directly instead; this is specifically for the combined multi-dimension sweep.
---

# Audit Scan

Resolve internal library paths from this skill's actual location:
`<library-root>/_meta/<skill-name>/SKILL.md`. Do not assume `.agents/` or the
terminal directory. If the source path is unavailable, ask for it. Project
records under `frontcraft-agent/` belong to the consumer project root identified
by the task and its rules; ask if that root is ambiguous.

This is a **coordinator, not a new opinion**. Every finding here comes from
running the library's already-vetted skills and compiling their output —
never invent new audit criteria of your own. That's what keeps this from
duplicating `design-critique`, `web-design-guidelines`, `wcag-accessibility`,
etc.

## Before starting

Read `frontcraft-agent/project-info/project-stack.md` (run `_meta/project-stack-reader` first
if it doesn't exist) — know the stack before auditing it.

Check whether the `ui-ux-suite` MCP is connected (or at least usable via its
CLI, `npx ui-ux-suite <command>` — no MCP required for that). If not and you
want the deterministic layer, run `_meta/mcp-setup`. If the user doesn't
want to set it up, proceed with just the LLM-judgment skills below and say
plainly in the report that the deterministic layer wasn't run — don't skip
it silently.

## Sweep order

Run each in turn, on the real project (not hypothetically), and keep each
skill's findings attributed to it in the report — don't merge into one
voice, and never let a deterministic and an LLM-judgment finding blend into
a single unsourced claim.

1. **UX/UI** — `_skills/ui-ux/frontend-ui-engineering` (structure,
   componentization, state); if there's an existing design.md, cross-check
   against it for drift (`_meta/design-log`). If `ui-ux-suite` is available,
   add `_skills/ui-ux/component-audit` and `_skills/ui-ux/flow-audit` for
   the deterministic layer.
2. **Design** — `_skills/design/design-critique` (does it look intentional
   / meet its own stated direction). If `ui-ux-suite` is available, add
   `_skills/design/design-score` (objective score across 12 UX-law-backed
   dimensions) and `_skills/design/color-audit` (contrast/palette).
3. **Accessibility** — `_skills/acessibilidade/wcag-accessibility`
   (technical WCAG 2.2 AA conformance) then
   `_skills/acessibilidade/web-design-guidelines` (broader a11y/UX
   checklist). If `ui-ux-suite` is available, add
   `_skills/acessibilidade/a11y-audit` (axe-core-backed, objective) — when
   this and the WCAG skill's manual read disagree, flag it explicitly
   rather than picking one silently.
4. **Performance** — `_skills/devtools/performance-profiler` for the
   measurement methodology; escalate to `_skills/devtools/debug-optimize-lcp`
   or `_skills/devtools/memory-leak-debugging` only if that methodology
   surfaces a specific LCP or memory problem worth a dedicated pass.
5. **Responsiveness** — `_skills/responsividade/mobile-responsiveness`:
   common breakpoints render without overflow/overlap, touch targets are
   large enough on mobile, mobile-first layout holds up. If `ui-ux-suite`
   is available, add `_skills/responsividade/layout-audit` for the
   deterministic layer.
6. **Typography and tokens** (only if relevant to what prompted the audit,
   not a mandatory stage) — `_skills/css/type-audit` and
   `_skills/css/design-tokens`, both needing `ui-ux-suite`.

## Report

Save to `frontcraft-agent/auditoria/YYYY-MM-DD.md` in the project root (create
the `auditoria/` folder if it doesn't exist — never a loose file). Preserve an
existing `frontcraft-agent/README.md`; if it is missing, create it from
`_meta/project-stack-reader/assets/frontcraft-project-readme.md`. One file per
run; don't overwrite previous audits, so the user can track progress over
time.

```markdown
# Audit — YYYY-MM-DD

_Deterministic layer (ui-ux-suite): <ran | not available | user declined>_

## Summary
<one paragraph: overall state, most urgent items>

## UX/UI (frontend-ui-engineering[, component-audit, flow-audit])
- <findings, mark which source each came from>

## Design (design-critique[, design-score, color-audit])
- <findings, mark which source each came from>

## Accessibility (wcag-accessibility + web-design-guidelines[, a11y-audit])
- <findings, keep sources distinguishable; flag any disagreement between
  the manual WCAG read and the axe-core result explicitly>

## Performance (performance-profiler[/ debug-optimize-lcp][/ memory-leak-debugging])
- <findings>

## Responsiveness (mobile-responsiveness[, layout-audit])
- <findings, mark which source each came from>

## Priority next steps
1. <highest impact first>
```

## What NOT to do

- Don't skip the attribution per section — a finding with no source skill
  is not verifiable later, and a deterministic finding must stay
  distinguishable from an LLM-judgment one.
- Don't let this replace running a domain skill directly for a narrow ask
  ("check accessibility on this one page") — this is for the full sweep.
- Don't block the whole audit on `ui-ux-suite` being unavailable — run the
  LLM-judgment skills regardless and say plainly what was skipped.
