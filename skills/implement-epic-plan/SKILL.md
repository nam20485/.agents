---
name: implement-epic-plan
description: "Implements an approved epic plan for one phase of the development plan. Handles branch creation, task implementation, Definition of Done, PR creation, CI pipeline, review, merge, and post-implementation debriefing. Use when the user asks to implement an epic plan, execute a phase plan, or start working on a planned epic."
---

<objective>
Implement an approved phase epic plan, taking it from planning through implementation, review, merge, and post-implementation debriefing.
</objective>

<inputs>
- `$epic_plan`: path to the approved epic plan document (from the output of the `/plan-epic` skill)
</inputs>

<instructions>
You are executing the **Epic Implementation Workflow** for a single phase of the development plan.

## Prerequisites

- An approved phase epic document (provided via `$epic_plan`) with user stories, tasks, acceptance criteria, validation plans, and resolved decisions.
- A live `AGENTS.md` at the project root (seeded during the planning workflow).

## Workflow

Follow the implementation workflow defined in [references/epic-implementation-workflow.md](references/epic-implementation-workflow.md).

### Summary of Steps

1. **Logistics**
   - Create a new branch: `dev/phase_num-phase_name` (branch from `development`).

2. **Implementation**
   - Implement tasks per the phase plan, updating the document with status.
   - Update the phase document with: what was implemented, remaining items, blockers encountered, and updates needed for the main plan.
   - Create or update `AGENTS.md` following [references/AGENTS.md](references/AGENTS.md).

3. **Definition of Done**
   - All tasks completed and checked off
   - All acceptance criteria met and validated
   - Unit tests written and passing (>80% coverage)
   - Integration tests passing
   - Code formatted and linted
   - Agent readiness/validation steps passing per AGENTS.md
   - Documentation updated
   - No critical/high bugs open
   - Technical decisions documented
   - Dependencies, performance, and security addressed

4. **Review and Merge**
   - Create PR to `development` with: link to phase doc, summary, test results, technical decisions, performance/security assessment.
   - CI pipeline must pass (build, tests, coverage, security scan, format, lint).
   - Deploy to staging, run smoke tests, stakeholder validation.
   - Automated code review: delegate to `resolve-pr-comments` skill after tools post comments.

5. **Post-implementation Debriefing**
   - Present status, highlight issues/updates for the main plan.
   - Get approval to merge and update the main plan document.

## Guidelines

- Use delegation to subagents for specific tasks (validation plans, review comments).
- Regularly update the phase document with status and blockers.
- Document technical decisions as they are made.
- Always follow validation and agent-readiness guidelines from AGENTS.md.
- Always create commits via the `/safe-commit` skill.
</instructions>
