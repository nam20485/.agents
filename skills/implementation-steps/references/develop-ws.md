# Stage 4: develop-ws

Implement a workstream development plan — execute its tasks in order, ship the PR, and keep the
planning docs updated throughout.

## Input

- `$workstream-plan` — path to the `ws<N>-<slug>-development-plan.md` to implement (required).

## Process

### 0. Read everything before starting

Before writing any code, read:
1. **The workstream plan** (`$workstream-plan`) — fully, top to bottom. This is your task list.
2. **The parent implementation plan** (`docs/plans/<project>-implementation-plan.md`) — read the
   target workstream section and the Workstream overview table (§1). Check:
   - Are there dependencies on prior workstreams that haven't landed yet?
   - Is this workstream's status already ✅ or 🟡 (someone else started it)?
   - Are there guiding principles (§0) that constrain your implementation?
3. **The status doc** (if referenced) — for the upstream API facts (§2 of the ws-plan).

### 1. Check current progress

Read the parent plan's **Progress log** and **Workstream overview table**. Determine:
- Has any work on this workstream already landed? (Check git log, open branches.)
- Are there notes from prior attempts?
- What's the base branch and head hash?

If the workstream is already in progress (🟡), resume from where it left off rather than starting
over. Read the Implementation Notes section — it may record what was done and what remains.

### 2. Create the feature branch

Follow the ws-plan's branch workflow (§6). Create the branch off the latest base:

```bash
git switch <base-branch>
git pull --ff-only origin <base-branch>
git switch -c feat/<slug>
```

### 3. Execute tasks in order

Work through the tasks (T<N>.1, T<N>.2, …) in the ws-plan's task breakdown (§3). For each task:

1. **Implement** the change exactly as described. If the plan's code snippet needs adaptation
   (e.g. the surrounding code has changed), adapt it — but stay true to the intent.
2. **Check off** the task: flip `[ ]` → `[x]` in the ws-plan document.
3. **Build & test** after each logical group of tasks:
   ```bash
   <build command>    # MUST be 0 warnings / 0 errors
   <test command>     # all green
   ```
4. **Commit** in logical chunks matching the ws-plan's suggested commit strategy. Use
   conventional-commit style and reference the task IDs in commit messages:
   ```bash
   git commit -m "feat(<scope>): <message> (T1.1–T1.2)"
   ```

### 4. Handle deviations

If a task can't be implemented as planned (the API changed, the approach doesn't work, a
dependency is missing):
1. **Don't silently work around it.** Document the deviation in the ws-plan's task description
   (add a note explaining what changed and why).
2. **If it's a blocker** (can't proceed at all): update the parent plan's Workstream overview
   table status to ⏸️ blocked, add a Progress log entry explaining the blocker, and report to
   the user.
3. **If it spawns new work:** note it as a follow-up in the Implementation Notes section. If
   significant, consider spinning out a new workstream in the parent plan.

### 5. Run final verification

Before opening the PR, run the ws-plan's full verification (§5):
```bash
<restore command>
<build command>      # 0 warnings / 0 errors
<test command>       # all green, including new tests
```

Verify against the ws-plan's Definition of Done (§8). Check every box.

### 6. Open the PR

Follow the ws-plan's PR workflow (§6):
1. Create the PR body from the ws-plan's template (§7).
2. Push the branch and open the PR:
   ```bash
   git push -u origin feat/<slug>
   gh pr create --base <base-branch> \
     --title "feat(<scope>): <summary> (WS<N>)" \
     --body-file docs/plans/ws<N>-<slug>-pr-body.md
   ```

### 7. Update the planning docs (mandatory)

This is not optional. After the workstream ships (PR opened or merged), update **all three**
living-document sections:

#### a) Workstream plan — task checkboxes
Ensure every task in the ws-plan is checked off (`[x]`). If any were skipped, note why.

#### b) Parent plan — Workstream overview table (§1)
Update the workstream's row in the status table:
- 🟡 in progress → ✅ merged (once the PR lands)
- Or ⏸️ blocked if there's an unresolved blocker.

#### c) Parent plan — Progress log
**Prepend** a dated entry (newest at top):
```markdown
- **<YYYY-MM-DD>** — WS<N> (<title>) landed. PR #<n> (<branch>). Key commits: <hashes>.
  <One-line summary of what shipped>. <Any notable deviations or follow-ups>.
```

#### d) Parent plan — Implementation Notes
Fill in the **Implementation Notes** section for this workstream (e.g. §2.4 for WS1). Record:
- **Decisions made / deviations from plan** — what changed during implementation and why.
- **Harder/easier than expected** — surprises that future workstreams should know about.
- **Follow-ups discovered** — link to new tasks or workstreams if spun out.
- **Key commits / PR #** — the PR that landed this work.

This section is the institutional memory. It's what makes the next workstream faster and the next
agent smarter. Fill it in while the context is fresh — don't leave it empty.

## Resuming interrupted work

If the `develop-ws` stage is invoked on a workstream that's already in progress:
1. Read the Progress log — find the last entry for this workstream.
2. Read the ws-plan — see which tasks are checked vs. unchecked.
3. Read the Implementation Notes — see if any deviations were recorded.
4. Check `git status` and `git log` — see what's committed on the branch.
5. Resume from the first unchecked task.

Don't redo completed work. The planning docs are your checkpoint.

## Key principles

- **Update docs as you go, not at the end.** Check off tasks immediately after completing them.
  Add Progress log entries when commits land. The docs should reflect reality at all times — if
  you're interrupted, the next agent (or future-you) can pick up exactly where you left off.
- **Implementation Notes are filled after shipping.** Record what actually happened — decisions,
  surprises, follow-ups — while the context is fresh. This is the most valuable section for
  future work.
- **Don't silently deviate.** If the plan is wrong, say so in the docs. Silent deviations make
  the planning docs untrustworthy.
- **One PR per workstream.** Don't combine workstreams into one PR. If scope grew during
  implementation, split the workstream in the parent plan.
- **Verify before shipping.** The build must be clean and tests must pass. Never open a PR with
  failing tests or build warnings.
