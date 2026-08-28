# Stage 3: ws-plan

Create a self-contained, file-level development plan for **one workstream** — one focused PR.

## Output

`docs/plans/ws<N>-<slug>-development-plan.md`

## Template

Start from [../assets/templates/ws-plan-template.md](../assets/templates/ws-plan-template.md).

## Inputs

- **Implementation plan** (`docs/plans/<project>-implementation-plan.md`) — read the target
  workstream section (e.g. §2 for WS1). The Goal, Tasks, Acceptance, and Risks from the plan are
  your starting point. The ws-plan expands these into full file-level detail.
- **Status doc** (`docs/plans/<project>-integration-status.md`) — referenced for the upstream
  surface facts (§X cited in the header).

## Process

### 1. Read the parent plan

Read the implementation plan's section for the target workstream. Extract:
- The goal and scope.
- The task list (T<N>.1, T<N>.2, …) — these become the detailed task breakdown.
- Acceptance criteria and risks.
- Any design decisions (D1, D2, …) that need resolving.

### 2. Write the scope decision

§0 states explicitly what this PR delivers and what it defers. This boundary keeps the PR
focused and independently revertable. Favour "purely additive" scope when possible — new types,
new wiring, new tests, no removals. Removals and refactors go in a follow-up workstream.

### 3. Write the objective & success criteria

§1 is one paragraph describing the outcome, followed by 3–5 measurable success criteria. Use
`rg` checks, test assertions, and observable behavior changes — not vague statements.

Example success criteria pattern:
```markdown
After WS<N>:
- `rg '<symbol>' <path>` returns **<expected>** (today <current state>).
- <UI/behavior> shows <observable change>.
- A unit test <what it asserts>.
```

### 4. Record library/API facts

§2 is the "ground truth" for the task breakdown. Read the upstream source (local clone or
decompiled package) and record verified signatures and semantics. Cite file:line in the upstream.

This section exists so implementation doesn't rediscover these facts. Include:
- Method signatures with behavior notes (threading, timing, exceptions).
- Type definitions (record? sealed? members?).
- Enum values.
- Any lifecycle/timing facts that affect implementation (e.g. "callback fires lazily on first
  inference, not at startup").

### 5. Write the task breakdown

§3 is the heart of the document. Each task:
- Has a stable ID (T<N>.1, T<N>.2, …).
- Names the exact file to create/edit (full path).
- Describes the change (new type? edit to existing method? DI registration? UI surface?).
- Includes a code snippet or full implementation when it clarifies intent.

Group tasks logically:
1. **New types** (DTOs, interfaces, services).
2. **Wiring** (connecting new types to existing code).
3. **DI registration** (registering services in the composition root).
4. **UI surfacing** (ViewModel properties, View markup).
5. **Cleanup/bridge** (retiring old code — usually deferred to a follow-up WS).

### 6. Write the test plan

§4 names the test framework, references an existing test file for style, and lists specific test
cases with arrange/act/assert descriptions. Note testability — e.g. "the record is public with
init setters, so tests can build instances directly without a heavy dependency."

### 7. Write build & verify commands

§5 has the exact commands to run before opening the PR. These come from the project's existing
build/test setup. Include acceptance gates (0 warnings, tests green).

### 8. Write the branch & PR workflow

§6 has the exact git commands: create the branch off the base, commit in logical chunks
(conventional-commit style), push, and open the PR with `gh pr create`. Cite the repo's branch/PR
convention with an example merge commit.

### 9. Write the PR body template

§7 is a markdown template for the PR body, saved as a separate file and passed to
`gh pr create --body-file`. It covers: Summary, Changes, Scope, Tests, Verification checklist,
and Plan refs (linking back to the implementation plan and status doc).

### 10. Write Definition of Done & Out of scope

§8 is the DoD checklist. §9 explicitly lists what's NOT in this PR and where it goes instead.
This prevents scope creep during implementation.

## Key principles

- **Self-contained.** The ws-plan should be readable top-to-bottom without needing the parent
  plan. The parent plan provides context; this doc provides the execution detail.
- **One PR.** The whole workstream ships as one focused PR. If the task list is too big for one
  PR, the workstream should be split (revisit the parent plan).
- **File-level.** Every task names the file and the change. The `develop-ws` stage should be able
  to execute tasks in order without making design decisions.
- **Code snippets.** Include full code for new files. For edits, show the before/after or the
  new signature. Snippets make review faster and reduce ambiguity during implementation.
- **Explicit deferrals.** The "Out of scope" section is as important as the task list. It tells
  reviewers what's intentionally left out and why.
