---
name: mcp-setup
description: Detects which AI tool/IDE is currently running this session and configures a needed MCP server (e.g. ui-ux-suite, chrome-devtools-mcp) for that specific tool's own config format and location — instead of assuming Claude Code. Use whenever a skill in this library needs an MCP server that isn't connected yet, before telling the user the capability is unavailable. Do NOT use to install skills (that's find-skills) — this is only for wiring up MCP server connections.
---

# MCP Setup

Resolve internal library paths from this skill's actual location:
`<library-root>/_meta/<skill-name>/SKILL.md`. Do not assume `.agents/` or the
terminal directory. If the source path is unavailable, ask for it. Project
records under `frontcraft-agent/` belong to the consumer project root identified
by the task and its rules; ask if that root is ambiguous.

This library is meant to work the same way regardless of which AI tool
reads it — but neither skill discovery nor MCP configuration is universal:
every tool has its own supported locations and formats. This skill's job
is to not assume Claude Code (or any one tool) and instead figure out
what's actually running, then configure correctly for it.

## Step 1 — Detect the current tool

Don't guess from the folder name. Check, in order:
1. Environment/context clues already available in this session (tool name,
   working directory conventions, any system-level info already visible).
2. Marker files/folders in the project or its parents: `.cursor/` (Cursor),
   `.vscode/` + a `github.copilot` or `mcp` extension config (VS
   Code/Copilot), `.windsurf/` (Windsurf), `.trae/` (Trae), a Claude Code session (this
   skill running inside one is itself the signal).
3. If still unclear, **ask the user** which tool they're in rather than
   guessing wrong and writing a config file nothing reads.

## Step 2 — Use the platform adapter and current schema

Read the matching `_adapters/<tool>/README.md` first. Configuration schemas differ: Claude Code and Cursor use `mcpServers`; VS Code uses `servers`. Never copy a configuration file between tools without translating and validating its schema.

Conventions as of this writing (verify against the tool's current docs if
something doesn't work — these interfaces change, and this list won't
always be current):

| Tool | Config location | Scope |
|---|---|---|
| Claude Code | `.mcp.json` in project root | Project (shareable, commit it) |
| Claude Code (personal, not shared) | `~/.claude.json` under a project key, or `claude mcp add` CLI | User |
| Claude Desktop | `claude_desktop_config.json` (Windows: `%APPDATA%\Claude\`, macOS: `~/Library/Application Support/Claude/`) | App-wide |
| Cursor | `.cursor/mcp.json` in project root, or global `~/.cursor/mcp.json` | Project or user |
| Windsurf | Windsurf settings → MCP servers (check current docs; path has changed) | User |
| Trae | Settings → MCP; project `.trae/mcp.json` after enabling project-level MCP | User or project |
| VS Code (MCP/Copilot) | `.vscode/mcp.json` (`servers` schema); Agent Host may use workspace `.mcp.json` | Project |
| Other/unknown | Ask the user for the tool's MCP docs, or fall back to Step 4 | — |

## Step 3 — Obtain approval and write the config for that tool

Explain the concrete need, package/server, permissions, and target scope; obtain
approval before installing software or changing configuration unless already
authorized for this task. Preserve existing settings and secrets.
Use the server shape required by the detected tool. The example below is for
Claude Code and Cursor; it is not valid as-is for every client:

```json
{
  "mcpServers": {
    "<server-name>": {
      "command": "npx",
      "args": ["-y", "<package-name>", "--mcp"]
    }
  }
}
```

Write to the correct location from Step 2. If a config file already exists
there, merge into the server collection required by that client: `mcpServers`
for Claude Code/Cursor, or `servers` for VS Code's `.vscode/mcp.json`.
Preserve unrelated servers and all other configuration fields.

Tell the user what you did and that they likely need to restart/reload the
tool for it to pick up the new server.

## Optional Vue documentation MCP

For Vue/Nuxt tasks with version-specific API uncertainty, offer the optional Streamable HTTP server `vue-docs` at `https://mcp.vue-mcp.org/mcp`. It covers Vue, Nuxt, Pinia, Router, Vite, and Vitest documentation. Do not configure it globally or use it for a simple local edit.

Before using this MCP, explain the concrete need, ask whether the user wants
to use it, and wait for their answer, even if it is already connected. An
explicit authorization for this use in the current task is sufficient; a
generic implementation request is not. If configuration is also needed,
explain the target scope and obtain approval before changing configuration.
If the user declines, use suitable documentation without MCP when available;
otherwise state the limitation without inventing an API or a verified result.

## Step 4 — Fallback when MCP isn't available or wanted

Some tools don't support MCP, or the user may not want to configure it on
every machine. Check whether the underlying package also works as a plain
CLI (`ui-ux-suite` does: `npx ui-ux-suite <command>` with no MCP needed) —
if so, offer that alternative, explaining any download, execution, or data access.
A refusal of MCP is not authorization to install or run a CLI. Use the alternative
only when authorized for the task; otherwise continue with available methods
and state which checks were not executed. Do not equate refusal with technical
unavailability.

## Known MCP servers this library uses

| Server | Package | Used by |
|---|---|---|
| `ui-ux-suite` | `ui-ux-suite` | `_meta/audit-scan`, `_skills/acessibilidade/a11y-audit` |
| `chrome-devtools-mcp` | `chrome-devtools-mcp` | `_skills/devtools/chrome-devtools` and its siblings |
| `angular-cli` (official, built into Angular CLI v20.2+/stable v21+) | `@angular/cli` (via `mcp` subcommand) | `_skills/angular/angular-developer`, `_skills/angular/angular-architect` — check the project's Angular version first (`_meta/project-stack-reader`); older projects won't have this available |

When a new skill in this library needs an MCP server, add a row here so
this skill knows about it too.
