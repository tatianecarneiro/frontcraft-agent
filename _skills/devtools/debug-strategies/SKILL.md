---
name: debug-strategies
description: Systematic debugging methodology for hard-to-reproduce or unclear-root-cause frontend bugs — 11 concrete strategies (logging, component isolation, mocking, etc.), plus a discipline for tracking and cleaning up temporary debugging changes. Use when a bug is hard to reproduce consistently, the root cause is unclear, multiple systems may be involved (API calls, state, side effects), earlier fixes didn't work, or the fix will require temporary throwaway code to diagnose. Do NOT use for a bug whose cause is already obvious — just fix it. Do NOT use for MCP/connection failures — that's devtools/troubleshooting.
---

# Debug Strategies

A bug worth reaching for this skill is one where "just read the code and
fix it" hasn't worked. The value here is being systematic under
uncertainty, and never leaving temporary diagnostic code behind.

## Workflow

1. **Plan** — read the report and the relevant code, then say out loud
   which of the 11 strategies below you're going to try and why, before
   touching anything. Don't silently start hacking.
2. **Execute** — apply the chosen strategies, one at a time. Prefer the
   least invasive one first (see the table) and escalate only if it doesn't
   isolate the cause.
3. **Track every temporary change** — keep a running list (in scratch
   notes, or a temporary section at the top of your response) of every
   debugging change you make that isn't part of the actual fix: an added
   `console.log`, a hardcoded prop, a commented-out effect. Nothing gets
   left in "to be safe."
4. **Verify** — confirm the real root cause, not just a symptom that went
   away. If `chrome-devtools` (or the connected browser MCP) is available,
   confirm live rather than by inspection alone.
5. **Clean up** — remove every tracked temporary change from step 3 before
   calling the bug fixed. The diff should contain the fix, not the
   diagnostic scaffolding used to find it.

## The 11 strategies

| Strategy | What it does | Reach for it when |
|---|---|---|
| Logging | Structured `console.log`s tracing execution flow and variable state | First move for most bugs — cheap, non-invasive |
| Verify asset paths | `curl`/fetch to confirm an asset is actually served where expected | Something references a file/URL and silently fails |
| Trace async errors | Add explicit `catch`/`throw` around promises | A failure disappears into an unhandled rejection |
| Visual CSS debugging | Temporary borders/background colors to see layout boundaries | Layout, overflow, or spacing bug that's hard to reason about statically |
| Force media query states | Hardcode breakpoint/theme state instead of resizing/toggling | Responsive or dark-mode-specific bug that's fiddly to reproduce by hand |
| Hardcode state and props | Replace dynamic values with static data | Need to know if the bug is in the component's logic or in what feeds it |
| Mock API responses | Replace real network calls with fixed mock data | Need to separate a frontend bug from a backend/data one |
| Disable side effects | Comment out hooks/effects/callbacks one at a time | Multiple effects could be interacting; need to find which one |
| Component isolation | Render the suspect component alone, stripped of parent context | Suspect the bug depends on parent state/props you don't fully control |
| Bypass routing | Render outside the router | Suspect the router itself (guards, resolvers, params) is involved |
| Decompose to isolate | Break a complex component into smaller pieces temporarily | Component is too large to reason about as one unit |

## What NOT to do

- Don't apply all 11 strategies reflexively — pick the 1-3 that fit the
  symptom, per the table above.
- Don't skip step 3 (tracking) "because it's a small change" — small
  changes are exactly the ones that get left behind.
- Don't declare the bug fixed because a symptom stopped appearing without
  confirming you found the actual cause — that's how the same bug comes
  back in a different form later.
