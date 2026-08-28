Create 3 new skills related to automoating PR reviews:

1. *review-pr*: Review all changes in the PR thoroughly and create PR comments for any issues found. Input is PR number or link. Current repository is assumed.

2. *review-resolve-fix-pr*: execute the following three skills in order:
    - `/review-pr`
    - `/resolve-pr-comments`
    - `/fix-failing-workflows`

    Input is PR number or link (passed in to the first two skills that are executed). Current repository is assumed.
    The idea is to do a full pass on all outstadning issues blocking the PR from being mergeable, i.e. unresolved review comments, failing workflows.

3. *iterate-pr-problems*: Run `/review-resolve-fix-pr` skill in a loop UNTIL the `/review-pr` skill finds only minor or only minor issues AND all workflows are succeeding. That is, with respect to non-minor PR comments and failing workflows, it is in a state ready to merge,

    Input is PR number or link (passed in to the first two skills that are executed). Current repository is assumed.



The skills should be placed in the global `.agents/` dir: `~/.agents/skills/`.

Ensure that you follow the formal agent skills spec format.
