# <Project> — Implementation Plan for Remaining Items

**Status:** Draft for implementation · execution tracked in §1 (Status column) + the Progress log below
**Date:** <YYYY-MM-DD>
**Branch:** implement off `<base-branch>`; open PRs against `<base-branch>`
**Companion doc:** [`<project>-integration-status.md`](./<project>-integration-status.md) (what is committed vs. remaining)
**<Dependency> consumed:** `<Package>` **<version>** (<one-line note on any blocker state>)

This plan turns the "Remaining" columns of the status doc into ordered, concrete, file-level work. It is
scoped to **<Repo> (the consumer)**.

---

## 0. Guiding principles

> 3–5 principles that constrain every workstream. These are the "non-negotiables" — the rules
> that keep the integration safe (e.g. never regress the build, always provide a fallback).
> Reference them by number in task descriptions when relevant.

1. **<Principle 1 — e.g. Additive, with a fallback on every new path.>** <one-line elaboration>.
2. **Never regress the <chat/build/test> path.** Every workstream keeps `<build command>` 0-warning/0-error
   under `<WarningsAsErrors setting>` and the existing `<test project>` suite green.
3. **Mirror the upstream contract, don't reinvent it.** <elaboration>.
4. **<Principle 4 — e.g. Feature-flag the new UX.>** <elaboration>.
5. **<Principle 5 — e.g. Keep layers decoupled at the UI edge.>** <elaboration>.

---

## 1. Workstream overview & sequencing

> This table is the live status board for the whole plan. The `develop-ws` stage updates it
> as work lands. Keep it accurate — it's the first thing anyone reads to see where things stand.

Status legend: ⬜ not started · 🟡 in progress · ✅ merged · ⏸️ blocked/deferred/conditional · ➖ n/a

| # | Workstream | Status | Priority | Depends on | Approx. size |
|---|---|---|---|---|---|
| **WS1** | <One-line title> | ⬜ not started | <High/Medium/Low> | — | <Small/Medium/Large> |
| **WS2** | <One-line title> | ⬜ not started | <High/Medium/Low> | WS1 | <size> |
| **WS3** | <One-line title> | ⬜ not started | <High/Medium/Low> | WS1 | <size> |
| **WS4** | <Deferred tail> | ⏸️ backlog | Low | — | Large / ongoing |
| **WS5** | <Conditional workstream> | ⏸️ conditional (<gate>) | Low | <gate> | <size> |
| **WS6** | Merge `<branch> → <target>` | ⬜ not started | Process | WS1–WS<n> land | — |

**Recommended order:** WS1 → WS2 → WS3, then open the WS6 merge. WS4 is an ongoing backlog; WS5 is
gated on <a product decision> and stays out of scope until then.

---

## Progress log

> **MAINTENANCE (do this every time work lands):** flip the task's `[ ]` → `[x]` in its workstream
> section, update the §1 Status column, and **prepend a dated entry here** (include the PR # and key
> commits). Keep this reverse-chronological (newest at top).
>
> This log is the audit trail. Future-you (or a teammate) will read it to understand *what* landed,
> *when*, and *in what order*. Don't skip entries — even small commits get a line.

- **<YYYY-MM-DD>** — Plan authored; all workstreams **not started** (⬜). WS1 development plan ready at
  [`ws1-<slug>-development-plan.md`](./ws1-<slug>-development-plan.md), awaiting go-ahead to branch
  `feat/<slug>`.

---

## 2. WS1 — <Title> (<Priority>)

**Goal:** <One or two sentences on the outcome. Reference the upstream surface being consumed and the
user-visible or technical gap being closed.>

### 2.1 Tasks

> Each task is a checkbox (`- [ ]`) with a stable ID (T1.1, T1.2, …). These IDs are referenced in PR
> titles and commit messages. Be file-level specific: name the file, the method/type, and what changes.
> Include a code snippet or signature when it clarifies intent.

- [ ] **T1.1 — <Task title>.**
  <Details: what file to add/edit, what method/type to introduce. Include a code snippet or signature
  when it clarifies intent. Cite current code with file:line links.>
  ```csharp
  // <example signature or snippet>
  ```

- [ ] **T1.2 — <Task title>.**
  <Details.>

### 2.2 Acceptance — WS1
> Measurable gates. Favour test/`rg`/behavior checks over vague statements.
- <Bullet: a test/`rg`/behavior gate, measurable>.
- <Bullet>.

### 2.3 Risks
- <Bullet: e.g. lazy callback timing, threading, fallback behavior, API surprise>.
- <Bullet>.

### 2.4 Implementation Notes

> **Fill this in after WS1 ships** (maintained by the `develop-ws` stage). Record:
> - Decisions made / deviations from the plan and why.
> - Anything harder/easier than expected.
> - Follow-ups discovered (link to new tasks/WS if spun out).
> - Key commits / PR # that landed this WS.

- *(empty — to be filled after implementation)*

---

## 3. WS2 — <Title> (<Priority>)

**Goal:** <…>

### 3.1 Design decisions (resolve before coding)

> Design decisions are "resolve before coding" items. Each gets an ID (D1, D2, …) and is resolved
> with a rationale + a code reference showing the current state that motivates the decision.

- **D1 — <Decision>.** <Rationale + current code reference.>
- **D2 — <Decision>.** <…>

### 3.2 Tasks
- [ ] **T2.1 — <Task>.** <Details.>
- [ ] **T2.2 — <Task>.** <Details.>

### 3.3 Acceptance — WS2
- <Bullet>.

### 3.4 Out of scope (deferred)
- <Bullet>.

### 3.5 Implementation Notes
> **Fill this in after WS2 ships.**

- *(empty — to be filled after implementation)*

---

## 4. WS3 — <Title> (<Priority>)

- [ ] **T3.1 — <Task>.** <Details.>
- [ ] **T3.2 — <Task>.** <Details.>

### Acceptance — WS3
- <Bullet>.

### Implementation Notes — WS3
> **Fill this in after WS3 ships.**

- *(empty — to be filled after implementation)*

---

## 5. WS4 — Deferred tail (Low / ongoing backlog)

> Backlog items grouped for awareness. Not detailed with tasks — they get their own WS plan
> when picked up.

Not detailed here; tracked as backlog. Grouped for awareness:
- **<Group A>:** <items>.
- **<Group B>:** <items>.

When an item is picked up, follow the existing pattern: <one-line process>.

### Implementation Notes — WS4
- *(ongoing; note significant additions here)*

---

## 6. WS5 — <Conditional title> (Low / **conditional**)

> Gated items stay out of scope until the gate is met. Document the gate clearly so nobody
> implements this prematurely.

**Gated on <a product decision>.** <Why it's not needed now.> Do **not** implement unless <gate>.

If/when gated-in, the work is:
- <Step>.
- <Step>.

### Implementation Notes — WS5
- *(empty until gated in)*

---

## 7. WS6 — Merge `<branch> → <target>` (Process)

<Branch> is <N>+ commits ahead of <target>. After WS1–WS<n> land and CI is green on <branch>:
- Open `<branch> → <target>`; review the full commit range.
- Verify the <version> package restore works in CI.
- Update [`STATUS.md`](./STATUS.md) and this doc's progress log on merge.

### Implementation Notes — WS6
- *(empty until the merge lands)*

---

## 8. Definition of Done (per workstream)

> Global DoD that applies to every workstream. Individual WS plans may add WS-specific gates.

- [ ] Code builds with **0 warnings / 0 errors** under `<WarningsAsErrors setting>` (<projects>).
- [ ] `<test command>` green; new tests added for <this WS's behavior>.
- [ ] The <fallback/existing> path still works when <new feature> is off or errors.
- [ ] <No reinvention constraint — e.g. no app-side decode loops>.
- [ ] `STATUS.md` + this doc updated to reflect what landed; `rg <symbol>` returns <expected>.

---

## 9. Quick reference — key files touched

> At-a-glance table of which files each workstream touches. Useful for review and merge planning.

| Workstream | Files |
|---|---|
| WS1 | `<file>` (new), `<file>` (new), `<file>`, `<file>` |
| WS2 | `<file>`, `<file>`, `<file>` |
| WS3 | `<file>`, `<file>` (remove), `<file>` |
| WS5 | `<file>`, new <files> (only if <gate>) |

---

*This plan is derived from a direct read of the current `<branch>` source tree <and the local <upstream>
clone>. Task IDs (T1.1, T2.3, …) are stable references for PR titles and commit messages.*
