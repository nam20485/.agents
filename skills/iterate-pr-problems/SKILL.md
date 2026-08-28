---
name: iterate-pr-problems
description: Repeatedly reviews a GitHub pull request, resolves its review comments, and fixes failing workflows until the latest PR head has no non-minor findings and every check succeeds. Use when the user asks to iterate on a PR until it is ready to merge and provides a PR number or URL for the current repository.
compatibility: Requires git, Node.js, GitHub CLI (gh) with repository write access, network access, and the global review-resolve-fix-pr skill and its dependencies.
metadata:
  version: "1.0.0"
---

# Iterate a pull request until findings and checks are clean

Unbounded correction loop around `review-resolve-fix-pr` with explicit success and blocker exits. "Minor" means severity `P3`; `P0`, `P1`, and `P2` block readiness.

## Input

`$ARGUMENTS` must contain exactly one PR reference: a PR number or a canonical GitHub PR URL. Normalize it with the same current-repository and open-PR checks as `review-pr`:

1. `gh repo view --json nameWithOwner -q .nameWithOwner` → `OWNER/REPO`.
2. `gh pr view "$ARGUMENTS" --json number,url,state,headRefOid`. Stop on a missing or invalid reference.
3. `PR_NUMBER` from the `number` field; reject a `state` that is not `OPEN` or a canonical `url` outside `https://github.com/<OWNER/REPO>/pull/<PR_NUMBER>`.

## Loop

Set `iterations=0` and `previous_signature=none`, then repeat:

1. Invoke and await `/review-resolve-fix-pr "${PR_NUMBER}"` using the client's nested skill mechanism; if nested invocation is unavailable, read the sibling `review-resolve-fix-pr/SKILL.md` (in the skill directory beside this one) and execute it in this same agent with the same argument. Increment `iterations`.
2. Preserve that pass's full `REVIEW_RESOLVE_FIX_RESULT` line (`reviewed_head`, `final_head`, `non_minor_findings`, `minor_findings`, `unresolved_threads`, `checks_pass`, `checks_skipping`, `checks_fail`, `checks_pending`, `checks_cancel`, `workflows_succeeding`).
3. Re-query the current head before deciding: `gh pr view "${PR_NUMBER}" --json headRefOid -q .headRefOid`.

### Ready exit

Declare readiness only when the latest completed pass has all of:

- `non_minor_findings=0`
- `unresolved_threads=0`
- `workflows_succeeding=true`
- `reviewed_head == final_head == current headRefOid`

The head equality forces another full pass whenever resolving even a `P3` comment or fixing CI changed the code after the review. `P3` findings therefore do not block when they required no new commit and were resolved by the inner pass — that case satisfies the head equality.

On readiness, emit exactly:

```
ITERATE_PR_PROBLEMS_RESULT status=ready pr_number=<n> head=<sha> non_minor_findings=0 unresolved_threads=0 workflows_succeeding=true iterations=<n>
```

### Blocked exits — never ready

Stop with `status=blocked` when:

- a definitive auth or permission failure occurs,
- a dirty-worktree conflict prevents the pass (the inner skill stops without switching or committing; propagate its phase),
- an external or manual workflow cannot be made runnable, or
- the no-progress guard trips: two consecutive passes had the same head and the same non-minor-finding/check failure signature. After each pass compute `signature = (current headRefOid, non_minor_findings, the set of check names in fail/pending/cancel buckets)`; if it equals the previous pass's signature, stop.

On a blocker, emit exactly:

```
ITERATE_PR_PROBLEMS_RESULT status=blocked pr_number=<n> phase=<phase> reason=<concise-reason> iterations=<n>
```

`phase` names where the block occurred (for example `checkout`, `review`, `resolve-comments`, `workflows`); `reason` is concise and concrete. A blocked exit never claims readiness, and preserves the unmet condition in the reason.

### Otherwise

Start another full pass at step 1. Do not impose any cap on successful iterations; the only exits are ready and blocked.

## Output discipline

Describe readiness only as "ready with respect to review findings and checks". Never claim mergeability: merge conflicts, required approvals, and branch protection policy are outside these workflows.
