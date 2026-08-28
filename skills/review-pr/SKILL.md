---
name: review-pr
description: Thoroughly reviews every change in a GitHub pull request and posts verified findings as PR review comments. Use when the user asks to review, audit, or leave feedback on a PR and provides a PR number or URL for the current repository.
compatibility: Requires git, Node.js, GitHub CLI (gh) authenticated with pull-request read/write access, network access, and the global zen-comprehensive-review posting script.
metadata:
  version: "1.0.0"
---

# Review one pull request of the current repository

Review every change in a single GitHub pull request, verify every candidate finding against the captured code, and post exactly one review containing all surviving findings as inline comments. Never modify code, never read existing review comments or reviews, and never post speculative feedback.

## Input

`$ARGUMENTS` must contain exactly one PR reference: a PR number (for example `123`) or a canonical GitHub PR URL. Reject any other argument count with a clear error before doing anything else.

## Step 1 — Resolve and validate the PR reference

1. Resolve the current repository: `gh repo view --json nameWithOwner -q .nameWithOwner` → `OWNER/REPO`.
2. Resolve the reference: `gh pr view "$ARGUMENTS" --json number,url,state,baseRefName,baseRefOid,headRefOid,changedFiles`. A command failure means a missing or invalid reference: report the exact error and stop.
3. Normalize the reference to `PR_NUMBER` from the `number` field. Keep `url`, `state`, `baseRefName`, `baseRefOid`, `headRefOid`, and `changedFiles` as the snapshot metadata.
4. Reject and stop without posting when:
   - `state` is not `OPEN`, or
   - the canonical `url` is not `https://github.com/<OWNER/REPO>/pull/<PR_NUMBER>`.

   Never silently review a different repository.

## Step 2 — Capture an exact, complete snapshot

Do not check out, switch, or edit anything in the worktree; review correctness must not depend on the checked-out branch. Fetch into Git object storage and work from the captured OIDs.

1. `WORKDIR="$(mktemp -d)"` — one unique directory for every snapshot artifact of this run.
2. Determine the git remote that points at the current repository (normally `origin`; verify with `git remote -v`).
3. Fetch both sides: `git fetch <remote> "<baseRefName>" "pull/${PR_NUMBER}/head"`.
4. Verify the captured objects exist: `git cat-file -e "${baseRefOid}^{commit}"` and `git cat-file -e "${headRefOid}^{commit}"`.
5. Compute `MERGE_BASE="$(git merge-base "${baseRefOid}" "${headRefOid}")"`.
6. Write the complete diff: `git diff --find-renames --find-copies --binary "${MERGE_BASE}" "${headRefOid}" > "${WORKDIR}/pr.diff"`.
7. Completeness check: the number of changed paths `git diff --find-renames --find-copies --name-only "${MERGE_BASE}" "${headRefOid}" | wc -l` must equal the captured `changedFiles`.
8. If either OID cannot be verified, the diff cannot be produced, or the changed-path count mismatches, stop and report the incomplete snapshot. Never post a partial review.

## Step 3 — Read the changed code from the captured OIDs

- Post-change content of every added or modified file: `git show "${headRefOid}:<path>"`.
- Pre-change content of every deleted file and the old side of every rename: `git show "${MERGE_BASE}:<path>"`.
- Definitions, callers, and any code at either state: `git grep "<pattern>" "${headRefOid}" -- "<path>"`, and likewise against `"${MERGE_BASE}"` for the before-state.

## Step 4 — Review every changed file and every changed line

Process the files one by one in diff order; within each file, cover every changed line (the RIGHT side). For changed calls and contracts, inspect:

- the definition and signature of every called or changed function
- type correctness of arguments and return values, including at call sites
- callers whose contract changed — trace them with `git grep` and read them
- related tests and configuration that cover the changed behavior
- error paths: what gets stored, returned, cached, or leaked when an operation fails
- null, empty, zero, and other boundary inputs
- concurrency: race conditions and non-atomic sequences
- security: injection, missing validation, exposed secrets
- performance, where it has runtime impact
- before/after behavior: compare the merge-base version against the head version; will callers of the old behavior still work?

Accounting must include renamed, deleted, generated, and binary files. For non-text artifacts, inspect metadata and the generating or consuming source instead of pretending line-level text exists.

Do not read existing review comments or reviews. Do not modify any code. Do not report style, naming, or formatting-only notes.

## Step 5 — Verify, deduplicate, and grade findings

Use exactly this severity scale:

- `P0` — critical: crash, data loss, or security breach
- `P1` — high: significant correctness bug
- `P2` — medium: real issue with lower impact
- `P3` — minor: minor issue or suggestion

Only `P3` is minor; `P0`, `P1`, and `P2` are non-minor.

Verify every candidate finding against the captured code before accepting it, and deduplicate: one root cause becomes one comment that lists all affected locations. Discard speculative or unanchorable findings rather than posting misleading feedback.

Each surviving comment:

- anchors to the responsible RIGHT-side changed line (`"side": "RIGHT"`), and
- begins with `**[P0] <short title>**` (respectively `P1`/`P2`/`P3`), then states the wrong code, the root cause, the concrete consequence, all affected locations, and a fix direction.

## Step 6 — Build the review payload

Write `${WORKDIR}/payload.json`: one `event: "COMMENT"` review with every P0–P3 finding inline.

```json
{
  "event": "COMMENT",
  "body": "<see below>",
  "comments": [
    {
      "path": "src/example.ts",
      "line": 42,
      "side": "RIGHT",
      "body": "**[P1] <short title>** — wrong code, root cause, concrete consequence, all affected locations, fix direction."
    }
  ]
}
```

The review `body` is:

- `LGTM` when there are no findings; otherwise
- `Automated review completed; see inline comments.`

In both cases append, on a new line at the end of `body`, the exact hidden marker with this run's real values:

```
<!-- review-pr-result head=<headRefOid> p0=<n> p1=<n> p2=<n> p3=<n> non_minor_findings=<n> minor_findings=<n> total_findings=<n> -->
```

where `non_minor_findings = p0 + p1 + p2`, `minor_findings = p3`, and `total_findings = p0 + p1 + p2 + p3`.

## Step 7 — Head-stability check, then post

1. Immediately before each posting attempt, re-read the head: `gh pr view "${PR_NUMBER}" --json headRefOid -q .headRefOid`. If it differs from the reviewed `<headRefOid>`, discard the snapshot and the payload and repeat from Step 2. After three consecutive head changes, stop and report the skill as blocked — never post comments against a stale snapshot.
2. Post with the confirmed CLI of the strict poster, which validates RIGHT-side line numbers against the diff file and retries transient API errors itself:

   ```bash
   node "$HOME/.agents/skills/zen-comprehensive-review/scripts/post_review_strict.js" \
     "<OWNER/REPO>" "<PR_NUMBER>" "${WORKDIR}/pr.diff" "${WORKDIR}/payload.json"
   ```

3. On its line-number error, correct each rejected comment to the responsible line inside the reported valid diff range and re-run the poster. Never move a comment to unrelated code merely to make posting pass.

## Step 8 — Emit the result line

On success, end the run with exactly this single parseable line, with real values:

```
REVIEW_PR_RESULT pr_number=<n> reviewed_head=<sha> p0=<n> p1=<n> p2=<n> p3=<n> non_minor_findings=<n> minor_findings=<n> total_findings=<n> review_posted=true
```

`reviewed_head` is the `<headRefOid>` of the snapshot that was actually reviewed and posted against.
