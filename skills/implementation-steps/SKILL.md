---
name: implementation-steps
description: >-
  4-stage planning and implementation pipeline for software integration work. Creates an
  integration status doc (what's committed vs remaining), an implementation plan (ordered
  workstreams), a workstream development plan (file-level tasks for one PR), then executes
  that workstream. Stages: get-status, plan, ws-plan, develop-ws. USE FOR: integration
  planning, workstream planning, check committed vs remaining, create implementation plan,
  implement a workstream, plan a PR, surface diagnostics, track integration progress.
---

# Implementation Steps

A structured 4-stage pipeline for turning an integration status assessment into shipped code.
Each stage produces or consumes a standardized planning document, creating an audit trail from
"what does the upstream expose?" all the way to "this PR landed, here's what we learned."

## Why this exists

Integration work benefits from a paper trail. These four documents — created in sequence — give
you a verified inventory of surfaces, an ordered plan of attack, a file-level task list for each
PR, and a record of what actually happened during implementation. They are designed to be read by
both humans and agents: future-you (or an agent resuming work) can pick up at any stage by reading
the existing docs.

## The 4 stages

| Stage | Command | Produces | Consumes | Reference |
|-------|---------|----------|----------|-----------|
| 1 | `get-status` | `<project>-integration-status.md` | The codebase + upstream | [references/get-status.md](references/get-status.md) |
| 2 | `plan` | `<project>-implementation-plan.md` | The status doc | [references/plan.md](references/plan.md) |
| 3 | `ws-plan` | `ws<N>-<slug>-development-plan.md` | The implementation plan | [references/ws-plan.md](references/ws-plan.md) |
| 4 | `develop-ws` | Shipped code + updated docs | A workstream dev plan | [references/develop-ws.md](references/develop-ws.md) |

### Stage dependencies

```
get-status  →  plan  →  ws-plan  →  develop-ws
   (1)          (2)       (3)          (4)
```

Each stage feeds the next, but stages can be re-run independently:
- `get-status` can be re-run to refresh a stale status doc.
- `plan` can be re-run if workstreams change.
- `ws-plan` is run once per workstream.
- `develop-ws` is run once per workstream (or resumed if interrupted).

### Skipping stage 1

You may skip `get-status` when the scope is already crystal clear (e.g. the upstream exposes one
surface and it's obvious what's missing). If skipped, the `plan` stage must gather that context
itself at the start — which is good practice regardless.

## How to invoke

Determine the stage from the user's request:

- **"What's committed vs remaining?" / "check integration status" / "what does the upstream expose?"**
  → `get-status`
- **"Create an implementation plan" / "plan the workstreams" / "break down the remaining work"**
  → `plan`
- **"Plan WS1" / "create a workstream plan" / "plan this PR"**
  → `ws-plan`
- **"Implement WS1" / "develop this workstream" / "execute the plan"**
  → `develop-ws`

Then read the corresponding reference file for full instructions.

## Arguments

| Argument | Required by | Description |
|----------|-------------|-------------|
| `$stage` | All | One of: `get-status`, `plan`, `ws-plan`, `develop-ws` |
| `$workstream-plan` | `develop-ws` | Path to the wsN development plan to implement |
| `$project-name` | Optional | Short slug for output filenames (default: infer from repo) |
| `$output-dir` | Optional | Where to write docs (default: `docs/plans/`) |

## Output conventions

All documents are written to `docs/plans/` (create the directory if it doesn't exist).

| Stage | Filename pattern | Example |
|-------|-----------------|---------|
| `get-status` | `<project>-integration-status.md` | `auth-integration-status.md` |
| `plan` | `<project>-implementation-plan.md` | `auth-implementation-plan.md` |
| `ws-plan` | `ws<N>-<slug>-development-plan.md` | `ws1-oauth-flow-development-plan.md` |

## Templates

Each document stage starts from a template in [assets/templates/](assets/templates/):

- [status-template.md](assets/templates/status-template.md) — for `get-status`
- [plan-template.md](assets/templates/plan-template.md) — for `plan`
- [ws-plan-template.md](assets/templates/ws-plan-template.md) — for `ws-plan`

Read the relevant template, fill in the `<placeholder>` markers with project-specific content, and
write the result to the output path.

## Core principles (apply to all stages)

1. **Evidence-based.** Every claim about what's committed or missing cites a file path, `rg` result,
   or commit hash. Don't assert without proof — the whole point is a verified inventory.
2. **File-level specificity.** Tasks name the exact file to create/edit and the type/method to
   introduce. Vague tasks like "add streaming support" are not actionable.
3. **Stable IDs.** Task IDs (T1.1, T2.3), workstream IDs (WS1, WS2), and decision IDs (D1, D2) are
   stable references used in PR titles, commit messages, and progress logs.
4. **Living documents.** The implementation plan's Progress log, Workstream overview table, and
   per-WS Implementation Notes sections are updated as work lands — they are not write-once.
5. **One PR per workstream.** Each workstream ships as one focused, independently revertable PR.

## Execution

For each invocation:

1. Determine `$stage` from the user's request.
2. Read the corresponding reference file below.
3. Read the relevant template (for stages 1–3).
4. Follow the instructions in the reference file.
