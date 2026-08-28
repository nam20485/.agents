---
name: review-resolve-fix-pr
description: Runs a full PR readiness pass by reviewing the pull request, resolving all review comments, and fixing failing workflows in that order. Use when the user asks to review and repair every issue blocking a PR and provides a PR number or URL for the current repository.
compatibility: Requires git, Node.js, GitHub CLI (gh) with repository write access, network access, and the global review-pr, resolve-pr-comments, and fix-failing-workflows skills.
metadata:
  version: "1.0.0"
---

# One full PR readiness pass: review → resolve comments → fix workflows

Fail-fast sequential orchestrator. Each phase runs to completion before the next begins. Review findings are normal output, never failures; only definitive auth, permission, checkout, or child-skill failures stop the sequence.

## Input

`$ARGUMENTS` must contain exactly one PR reference: a PR number or a canonical GitHub PR URL.

## Step 1 — Normalize the PR reference

Same rules as `review-pr`:

1. Resolve the current repository: `gh repo view --json nameWithOwner -q .nameWithOwner` → `OWNER/REPO`.
2. Resolve the reference: `gh pr view "$ARGUMENTS" --json number,url,state,baseRefName,baseRefOid,headRefOid,changedFiles`. Stop on a missing or invalid reference.
3. Normalize to `PR_NUMBER` from the `number` field. Keep `headRefOid` as the head captured before any phase runs.
4. Reject and stop when `state` is not `OPEN` or the canonical `url` is not `https://github.com/<OWNER/REPO>/pull/<PR_NUMBER>`; never operate on another repository.

## Step 2 — Prepare the worktree before any child skill can mutate code

1. Require a clean worktree: `git status --porcelain` must output nothing. If local changes exist, stop without switching or committing anything and name the dirty worktree as the blocked phase.
2. If the current branch/HEAD is not the PR head, run `gh pr checkout "${PR_NUMBER}"`.
3. Verify `git rev-parse HEAD` equals the captured `headRefOid`. On mismatch, stop and report the checkout mismatch as the blocked phase.

## Step 3 — Run the three phases in order, awaiting each

Invoke each child skill with the client's nested skill mechanism and wait for it to finish before starting the next:

1. `/review-pr "${PR_NUMBER}"` — capture its final `REVIEW_PR_RESULT` line (`reviewed_head`, `p0`, `p1`, `p2`, `p3`, `non_minor_findings`, `minor_findings`, `total_findings`, `review_posted`).
2. `/resolve-pr-comments "${PR_NUMBER}"` — treat it as complete only after its mandated final re-query reports zero unresolved threads.
3. `/fix-failing-workflows` with no argument — it checks all workflows and loops until they pass.

If nested skill invocation is unavailable in the client, read the sibling `SKILL.md` of each child (`review-pr`, `resolve-pr-comments`, and `fix-failing-workflows`, in the skill directories beside this one) and execute it in this same agent with the same arguments and the same ordering.

A definitive auth, permission, checkout, or child-skill failure stops the sequence immediately: name the blocked phase (`review`, `resolve-comments`, or `workflows`) and the cause, and do not emit the aggregate result line. Findings, however severe, are normal output and never stop the sequence.

## Step 4 — Wait for the PR checks to settle, then classify

1. `gh pr checks "${PR_NUMBER}"` — if the check list is empty, checks succeed: all counts are zero and `workflows_succeeding=true`.
2. Otherwise settle first: `gh pr checks "${PR_NUMBER}" --watch --interval 10`.
3. Classify with `gh pr checks "${PR_NUMBER}" --json name,bucket,state` and count per bucket:
   - success buckets: `pass`, `skipping`
   - non-success buckets: `fail`, `pending`, `cancel`

   `workflows_succeeding=true` if and only if `checks_fail=0`, `checks_pending=0`, and `checks_cancel=0`.

## Step 5 — Re-read the final PR head

Resolving comments and fixing workflows may have pushed commits. Re-query `gh pr view "${PR_NUMBER}" --json headRefOid -q .headRefOid` and use that value as `final_head`.

## Step 6 — Emit the aggregate result line

End with exactly this single parseable line, with real values:

```
REVIEW_RESOLVE_FIX_RESULT pr_number=<n> reviewed_head=<sha> final_head=<sha> non_minor_findings=<n> minor_findings=<n> unresolved_threads=0 checks_pass=<n> checks_skipping=<n> checks_fail=<n> checks_pending=<n> checks_cancel=<n> workflows_succeeding=<true|false>
```

- `reviewed_head`, `non_minor_findings`, and `minor_findings` come from the captured `REVIEW_PR_RESULT` of phase 1.
- `unresolved_threads=0` holds because phase 2 was accepted only on its zero-unresolved final query.
- The check counts and `workflows_succeeding` come from the Step 4 classification; `final_head` from Step 5.
