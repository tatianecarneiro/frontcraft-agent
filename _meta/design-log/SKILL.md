---
name: design-log
description: "Maintains frontcraft-agent/project-info/design.md — a persistent visual-identity file following the DESIGN.md spec, so durable UI/UX and design decisions survive across sessions. Use only when visual identity is needed or changes: UI/UX, theming, tokens, typography, layout, or reusable visual components. Do not use for functional, routing, state, test, or non-visual maintenance work."
---

# Design Log

Resolve internal library paths from this skill's actual location:
`<library-root>/_meta/<skill-name>/SKILL.md`. Do not assume `.agents/` or the
terminal directory. If the source path is unavailable, ask for it. Project
records under `frontcraft-agent/` belong to the consumer project root identified
by the task and its rules; ask if that root is ambiguous.

Keeps `frontcraft-agent/project-info/design.md` in sync with real design decisions, using the
[DESIGN.md format](https://github.com/google-labs-code/design.md): YAML
token front matter + prose sections, in this fixed order — Overview, Colors,
Typography, Layout, Elevation & Depth, Shapes, Components, Do's and Don'ts.

## Before doing anything: check the maintenance mode

Read `frontcraft-agent/project-info/project-stack.md` → `design.md maintenance: Mode`. If
that file does not exist, use `_meta/project-stack-reader` first. Do not open
or create `design.md` for a task that has no visual-design concern.

Before writing, preserve an existing `frontcraft-agent/README.md`; if it is
missing, create it from `_meta/project-stack-reader/assets/frontcraft-project-readme.md`.

- **automatic** — write the update, mention it happened, don't ask first.
- **ask-always** — show the proposed addition/change and wait for
  confirmation before writing.
- **manual** — never write. Say "this could go in design.md" and let the
  user copy it in themselves.

## First-time setup (no design.md yet)

Check `project-stack.md` → "Existing design system on entry":
- **Yes** → ask the user for the source (Figma export, brand guide, existing
  DESIGN.md, screenshots) and transcribe it into the token schema below
  rather than inventing anything new.
- **No** → build it incrementally as `frontend-design`/`tailwind-theme-builder`/
  `color-mode-and-theme` make real decisions. Don't front-load a full file
  with placeholder values — an empty section is more honest than an invented
  one.

## Token schema (YAML front matter)

```yaml
---
name: <project or brand name>
colors:
  primary: "#..."
  secondary: "#..."
  tertiary: "#..."
  neutral: "#..."
typography:
  h1: { fontFamily: ..., fontSize: ... }
  body-md: { fontFamily: ..., fontSize: ... }
rounded:
  sm: 4px
  md: 8px
spacing:
  sm: 8px
  md: 16px
components:
  button-primary:
    backgroundColor: "{colors.tertiary}"
    textColor: "{colors.neutral}"
    rounded: "{rounded.sm}"
---
```

Use `{colors.primary}`-style references instead of repeating raw values —
that's what the spec's linter checks for (`broken-ref`, `orphaned-tokens`).

## Validate before saving

If `@google/design.md` is available (`npx @google/design.md lint
frontcraft-agent/project-info/design.md`), run it before writing and surface any errors —
especially `contrast-ratio` (WCAG AA) and `missing-primary`/`missing-typography`.
If the CLI isn't available, at minimum check by hand: every `{token.path}`
reference resolves to something actually defined, and a `primary` color and
at least one typography token exist.

## Useful side effect for this stack

`npx @google/design.md export --format css-tailwind frontcraft-agent/project-info/design.md`
turns the tokens straight into a Tailwind v4 `@theme { ... }` block — worth
mentioning to the user when `tailwind-theme-builder` or
`design-system-patterns` are doing implementation work, instead of
hand-copying values.

## Syncing after a rebrand or refactor

`design.md` can drift from reality — a rebrand, a Tailwind config refactor,
or a theme overhaul can change tokens without anyone updating the file.
When the user asks to "sync design.md with the codebase" (or you notice
values that look stale while doing other work), re-derive the actual tokens
from the source of truth — CSS custom properties, `tailwind.config.*`/`@theme`
blocks, theme files — and reconcile:

- A token whose real value no longer matches `design.md` → flag the
  drift and update per the maintenance mode (same automatic/ask-always/
  manual rule as everywhere else in this skill).
- A token used in code but absent from `design.md` → propose adding it.
- A token in `design.md` no longer referenced anywhere in code → flag as
  possibly stale, don't delete without confirming — it may be intentional
  (reserved for an upcoming screen).

## What NOT to do

- Don't decide new aesthetic direction here — that's `design/frontend-design`.
  This skill only records decisions already made elsewhere.
- Don't duplicate token values that already exist under a different name —
  check existing tokens before adding a new one.
- Don't reorder or rename the eight spec sections; unknown sections are
  preserved but the eight canonical ones must stay in the spec's order.
