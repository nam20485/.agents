# WS<N> Development Plan — <Title>

**Status:** Draft, awaiting approval
**Date:** <YYYY-MM-DD>
**Base branch:** `<branch>` (head `<short-hash>`)
**Target PR base:** `<branch>`
**Parent plans:** [`<project>-implementation-plan.md`](./<project>-implementation-plan.md) §<n> (WS<N>); status: [`<project>-integration-status.md`](./<project>-integration-status.md) §<X>

This is a self-contained, file-level plan for **one focused PR**. It is **<purely additive | a refactor | …>**
(see scope decision below). Read it top-to-bottom; the branch/PR commands are at the end.

---

## 0. Scope decision (read first)

> State the scope boundary up front so reviewers and implementers agree on what's in/out.
> "Purely additive" plans are low-risk and independently revertable — favour that when possible.

WS<N> ships **<what this PR delivers>** — <new types, new wiring, …>. It does **not** <what it avoids>.

- **In scope:** <bullet list of what's included>.
- **Deferred to <WS-k> (next PR):** <bullet list of explicit deferrals + why>.

This keeps WS<N> low-risk, fast to review, and independently revertable.

---

## 1. Objective & success criteria

> One paragraph describing the outcome. Then 3–5 measurable success criteria.
> Reference the upstream surface being consumed and the gap being closed.

<One paragraph: the outcome. Reference the upstream surface being consumed and the gap being closed.>

After WS<N>:
- `rg '<symbol>' <path>` returns **<expected>** (today <current state>).
- <UI/behavior> shows <observable change>.
- A unit test <what it asserts>.
- `<build>` and `<test>` are green; **<no removals / no behavioral change to X>**.

---

## 2. <Library/API> facts (verified in the local clone <or package>)

> Record the verified signatures/semantics here so implementation doesn't rediscover them.
> Cite source file + line in the upstream. This section is the "ground truth" for the task breakdown.

- `<Type>.<Member>` is `<signature>` ([`<upstream-path>:<line>](<url>)). It <behavior note — threading, timing, exceptions>.
- `<Type>` is a `sealed record` (`<upstream-path>`) with: `<members>`.
- `<Enum>` values: `<list>`.
- <Any other fact that affects implementation — e.g. `WarmupOnLoad = true` means the callback fires lazily>.

---

## 3. Task breakdown

> Each task is file-level: name the file to create/edit, the type/method to introduce, and
> show a code snippet. Tasks are numbered T<N>.1, T<N>.2, … and referenced in commits.

### T<N>.1 — <Task title> (`<Project>.<Layer>`)
**New file** `src/<…>/<File>.<ext>`:

```csharp
// <full snippet or signature>
```

### T<N>.2 — <Task title> (`<Project>.<Layer>`)
**New file** `src/<…>/<File>.<ext>` — <one-line description of the implementation>:

```csharp
// <full snippet>
```

### T<N>.3 — <Task title> (`<Project>.<Layer>`)
**Edit** `src/<…>/<File>.<ext>`. <Describe the change. Include a before/after snippet when it clarifies.>

```csharp
// <snippet>
```

### T<N>.4 — Register + wire in DI (`<Project>` app)
**Edit** `src/<…>/<File>.<ext>` `<Method>`:
1. <Step>.
2. <Step>.

### T<N>.5 — Surface in UI (`<Project>` app)
**Edit** `src/<…>/<File>.<ext>`:
- <Bullet of VM property / view change>.

```csharp
// <snippet>
```

**Edit** `src/<…>/<File>.<ext>` — insert <a block>:

```xml
<!-- snippet -->
```

> **Disposal / lifecycle note:** <if relevant — unsubscribe, marshal to UI thread, etc.>.

---

## 4. Tests

> Name the test framework and an existing test file for style reference. List specific test
> cases with arrange/act/assert descriptions. Note testability (e.g. "records have init setters,
> so tests can build instances without heavy dependencies").

Test stack: **<framework>** (see `<existing-test-file>` style).
**New file** `src/<…>/<TestFile>.cs`:

- `<TestName>`: <arrange> → <act> → assert <expected>.
- `<TestName>`: <…>.
- `<TestName>`: <…>.
- (Optional) <an integration/VM test>.

> <Note on testability — e.g. "the record is public with init setters, so tests can build instances directly without <heavy dependency>">.

---

## 5. Build & verify (run before opening the PR)

From the repo root (`<repo-root>`):

```bash
# 1. Restore
<restore command>

# 2. Build — MUST be 0 warnings / 0 errors (<WarningsAsErrors>)
<build command>

# 3. Test (new tests + full regression)
<test command>
```

Acceptance gates:
- `<build>` exits 0 with no warnings.
- `<test>` all green.
- Manual smoke (optional): <steps>.

---

## 6. Branch & PR workflow

> Cite the repo's branch/PR convention with an example merge commit. Provide the exact
> commands: create branch, commit in logical chunks (conventional-commit style), push, open PR.

> Convention: <one line on the repo's branch/PR convention, citing an example merge commit>.

### Create the branch off `<base-branch>`

```bash
cd <repo-root>
git switch <base-branch>
git pull --ff-only origin <base-branch>          # start from latest
git switch -c feat/<slug>                          # WS<N> branch
```

### Implement, then commit in logical chunks

Match the existing conventional-commit style (`feat(...)`, `test(...)`, `docs(...)`). Suggested split:

```bash
git add <files>
git commit -m "feat(<scope>): <message>"

git add <files>
git commit -m "feat(<scope>): <message>"

git add <files>
git commit -m "test(<scope>): <message>"
```

### Push and open the PR against `<base-branch>`

```bash
git push -u origin feat/<slug>

gh pr create --base <base-branch> \
  --title "feat(<scope>): <summary> (WS<N>)" \
  --body-file docs/plans/ws<N>-<slug>-pr-body.md
```

---

## 7. PR body template

> Create the PR body as a separate file and pass it with `--body-file`. It should summarize
> changes, scope, tests, and verification checklist.

Create `docs/plans/ws<N>-<slug>-pr-body.md` and use it with `--body-file` above:

```markdown
## Summary
WS<N> of the <project> implementation plan: <one-paragraph summary>.

## Changes
- <Bullet>.
- <Bullet>.

## Scope
<Purely additive / refactor / …>. <Explicit deferrals>.

## Tests
- <Bullet>.

## Verification
- [x] `<build>` 0 warnings / 0 errors
- [x] `<test>` green
- [ ] Manual: <steps>

## Plan refs
- `docs/plans/<project>-implementation-plan.md` §<n> (WS<N>)
- `docs/plans/<project>-integration-status.md` §<X>
```

---

## 8. Definition of Done

- [ ] Branch `feat/<slug>` off latest `<base-branch>`.
- [ ] T<N>.1–T<N>.<m> implemented; new tests added and passing.
- [ ] `<build>` clean (0 warnings); `<test>` green.
- [ ] PR opened against `<base-branch>` with the body above; CI green.
- [ ] <No behavioral change to X; no removals (those are <WS-k>)>.
- [ ] `rg '<symbol>' <paths>` returns <expected>.

---

## 9. Out of scope (explicit)

> Explicitly list what's NOT in this PR and where it goes instead. This prevents scope creep
> and gives reviewers confidence the deferrals are intentional.

- <Bullet> → **<WS-k>**.
- <Bullet> → backlog.
