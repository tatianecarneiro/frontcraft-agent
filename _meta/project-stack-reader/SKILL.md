---
name: project-stack-reader
description: Maintains the required frontcraft-agent/project-info/project-stack.md with confirmed framework, styling, tooling, and project-rule facts. Use to bootstrap a new front-end project, establish an existing project's stack, or record a confirmed structural change. Do not use for a narrow task that needs no stack decision.
---

# Project Stack Reader

Resolve internal library paths from this skill's actual location:
`<library-root>/_meta/<skill-name>/SKILL.md`. Do not assume `.agents/` or the
terminal directory. If the source path is unavailable, ask for it. Project
records under `frontcraft-agent/` belong to the consumer project root identified
by the task and its rules; ask if that root is ambiguous.

`frontcraft-agent/project-info/project-stack.md` is the durable record of facts other skills need. Project rules found in `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/`, `.windsurfrules`, `.kombai/rules/`, or equivalent locations are binding.

## Modes

Read applicable rules before discovery or writes, including nested/scoped
instructions and `.trae/rules/`. Record paths and scope rather than a substitute
copy. Preserve the rules. If they prohibit `frontcraft-agent/`, resolve that conflict
before creating it. The project documentation policy overrides this default.

Before the first Frontcraft-managed write, ensure `frontcraft-agent/README.md`
exists. Create it from `assets/frontcraft-project-readme.md`, preserving an
existing file. This README identifies the generated area; do not create the
folder merely because the agent was loaded when no managed artifact is needed.

### Bootstrap — new project

Create `frontcraft-agent/project-info/project-stack.md` once. Record only known facts: the requested stack, package manager if selected, existing rule files, and whether a design source already exists. Write `not decided yet` for unknown framework, styling, tests, state, and dark-mode choices. Do not create `design.md` here.

As implementation makes a confirmed structural decision (for example Angular, React, Vue, Nuxt, Tailwind, a UI library, or test runner), update the matching field. Ask the user only if an undecided choice blocks the current task.

### Existing project

Read rules first, then detect facts from the smallest useful set of evidence: `package.json`, lockfile, relevant framework/CSS/test configuration, and folder structure. For a full discovery or migration, summarize framework and version, UI library, styling, state, tests, package manager, monorepo tool, and rules; confirm ambiguous inferences before saving. For a focused task, only update the record when a structural change is confirmed.

## Design-log preference

Ask once how `frontcraft-agent/project-info/design.md` should be maintained: `automatic`, `ask-always`, or `manual`. It applies only when UI/UX or design work creates or changes a durable visual decision. A functional task must not create or read `design.md` merely because this preference exists.

## Template

```markdown
# Project Stack

_Last verified: YYYY-MM-DD_

## Framework
- Framework: <name/version or not decided yet>
- UI library: <name/version, none, or not decided yet>

## Styling
- Approach: <approach or not decided yet>
- Dark mode: <mechanism, no, or not decided yet>

## State management
- <tool, none, or not decided yet>

## Tooling
- Package manager: <tool or not decided yet>
- Monorepo tool: <tool or none>
- Test setup: <tool or not decided yet>

## Project rules
- Found: <yes/no>
- Location(s): <paths or none found>

## design.md maintenance
- Mode: <automatic | ask-always | manual | not decided yet>
- Existing design system on entry: <source, no, or not decided yet>
```
