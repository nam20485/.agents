# Stage 2: plan

Create an implementation plan that turns the status doc's "Remaining" items into ordered,
concrete, file-level workstreams.

## Output

`docs/plans/<project>-implementation-plan.md`

## Template

Start from [../assets/templates/plan-template.md](../assets/templates/plan-template.md).

## Inputs

- **Status doc** (`docs/plans/<project>-integration-status.md`) — if it exists, read it. The
  "Remaining" columns and §H (recommended next steps) are your starting point.
- If the status doc does **not** exist (stage 1 was skipped), gather that context yourself first:
  read the codebase, identify the upstream surfaces, and determine what's committed vs. remaining.
  This upfront research is good practice regardless.

## Process

### 1. Read the status doc

Read the full status doc. Pay special attention to:
- §0 Bottom line table — the at-a-glance status of every surface.
- §H Recommended next steps — the suggested priority order.
- Any partial surfaces (🟡) — these are the main source of workstreams.
- Any "not wired" surfaces (❌) — usually high-value, low-effort.

### 2. Define guiding principles

Write 3–5 principles that constrain every workstream in this plan. These are the safety rails.
Common patterns:
- **Additive with fallback** — new paths always have a one-shot/legacy fallback.
- **Never regress the build** — every workstream keeps the build 0-warning/0-error and tests green.
- **Mirror the upstream contract** — consume upstream types directly; don't reinvent.
- **Feature-flag new UX** — gate new behavior behind a setting, default on with fallback.
- **Decouple at the UI edge** — keep app/UI types separate from library types.

### 3. Define workstreams

Group the "Remaining" items into ordered workstreams. Each workstream:
- Has a clear goal (one or two sentences).
- Is sized (Small / Medium / Large).
- Has a priority (High / Medium / Low).
- Lists dependencies on other workstreams.
- Maps to roughly one PR.

Typical workstream patterns:
- **WS1–WS3** — the core work, ordered by dependency. High-priority items first.
- **WS4** — deferred tail (backlog). Low priority, ongoing.
- **WS5** — conditional/gated work (only if a product decision is made). Mark ⏸️.
- **WS6** — merge/release process step.

### 4. Fill the Workstream overview table

Populate §1 with the status legend and one row per workstream. This table is the **live status
board** — it's updated as work lands (by the `develop-ws` stage). Set all workstreams to ⬜ not
started initially.

### 5. Write the Progress log

Add an initial entry to the Progress log (§Progress log). This is a **reverse-chronological**
audit trail. The `develop-ws` stage prepends entries here as work lands.

```markdown
- **<YYYY-MM-DD>** — Plan authored; all workstreams **not started** (⬜). WS1 development plan ready at
  [`ws1-<slug>-development-plan.md`](./ws1-<slug>-development-plan.md), awaiting go-ahead.
```

### 6. Detail each workstream

For each core workstream (WS1–WS3), write:

- **Goal** — the outcome, referencing the upstream surface and the gap being closed.
- **Tasks** — checkboxed (`- [ ]`), file-level, with stable IDs (T1.1, T1.2, …). Each task names
  the file to create/edit and the type/method to introduce. Include code snippets/signatures when
  they clarify intent.
- **Acceptance criteria** — measurable gates (tests, `rg` checks, behavior).
- **Risks** — what could go wrong (threading, timing, API surprises, fallback behavior).
- **Implementation Notes** — **leave empty.** This section is filled by the `develop-ws` stage
  *after* the workstream ships. It records decisions made, deviations from plan, things that were
  harder/easier than expected, and follow-ups discovered.

For deferred/backlog workstreams (WS4), just group items for awareness — no task breakdown.

For conditional workstreams (WS5), state the gate clearly and describe the work conditionally.

### 7. Write Definition of Done

§8 is a global DoD that applies to every workstream. Common items:
- Build is 0-warning/0-error under strict settings.
- Tests green; new tests added for the WS's behavior.
- The fallback/existing path still works when the new feature is off.
- No reinvention (e.g. no app-side decode loops if the library handles it).
- Status docs + this plan updated to reflect what landed.

### 8. Quick reference table

§9 is an at-a-glance table of which files each workstream touches. Useful for review and merge
planning.

## Key principles

- **Order matters.** Workstreams are sequenced by dependency. The recommended order is stated
  explicitly so implementation proceeds in the right sequence.
- **File-level tasks.** "Add streaming support" is not a task. "Add `IAsyncEnumerable<string>
  StreamResponseAsync(...)` to `ISLMService.cs`" is. Be specific enough that the `develop-ws`
  stage can execute without rediscovering the design.
- **Stable IDs.** Task IDs (T1.1), WS IDs (WS1), and decision IDs (D1) are referenced in PR
  titles and commit messages. Keep them stable — don't renumber.
- **Living documents.** The Progress log, WS overview table, and Implementation Notes are
  updated as work lands. This plan is not write-once.
- **Implementation Notes are filled later.** Don't pre-fill them. The `develop-ws` stage
  populates them after the workstream ships — that's when you know what actually happened.
