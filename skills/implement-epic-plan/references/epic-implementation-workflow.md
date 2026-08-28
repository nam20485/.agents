# Epic Implementation Workflow

> Companion document: [`epic-planning-workflow.md`](./epic-planning-workflow.md)

## Overview

This workflow is the **implementation** half of the standard process for delivering a phase of the development plan. It picks up once the [Planning Workflow](./epic-planning-workflow.md) has produced an approved phase epic document, and carries the phase through implementation, review, merge, staging, and post-implementation debriefing.

This workflow ensures that each phase is executed and documented, and that any issues or updates are properly communicated to the team and stakeholders.

## Scope

This workflow **covers**:

- Creating the phase branch (logistics)
- Implementing the phase's tasks and tracking status
- Meeting the Definition of Done
- Review and merge (PR creation, CI pipeline, staging deployment, automated code review)
- Post-implementation debriefing and updating the main plan

This workflow **does not cover** creating the phase epic document or resolving blockers/risks/questions — that is the [Planning Workflow](./epic-planning-workflow.md).

## Prerequisites

- An **approved phase epic document** produced by the [Planning Workflow](./epic-planning-workflow.md), with user stories, tasks, acceptance criteria, validation plans, and resolved decisions.
- A live [`AGENTS.md`](./AGENTS.md) at the project root, **seeded during the [Planning Workflow](./epic-planning-workflow.md)** — implementation must follow its validation and agent-readiness guidelines and keep it current.

## Outputs / Deliverables

- A merged PR for the phase branch into `development`
- The phase document updated with implementation status
- An updated [AGENTS.md](./AGENTS.md)
- Updates to the main/parent plan document where necessary

## Workflow

### Step 1 — Logistics

1. Create a new branch for the phase using the naming convention `dev/phase_num-phase_name` (branch from the `development` branch).

### Step 2 — Implementation

1. Implement the tasks for the phase, and update the markdown document with the status of each task.
2. Update the markdown document with the status of the epic and the phase:
   - What was implemented
   - If anything remains
   - Blockers or issues that were encountered
   - Updates for the main parent plan document if necessary (e.g. if timelines need to be adjusted, or if any changes to the overall plan are needed based on what was learned during the phase)
3. Create or update the [AGENTS.md](./AGENTS.md) file.

### Step 3 — Definition of Done

Before creating a PR, ensure the phase meets all of the following criteria:

- [ ] All tasks completed and checked off in phase document
- [ ] All acceptance criteria met and validated
- [ ] Unit tests written and passing (>80% coverage for new code)
- [ ] Integration tests passing
- [ ] Code formatted and linted (`dotnet format`, `trunk check`)
- [ ] Agent readiness/validation steps completed and passing as per [AGENTS.md](./AGENTS.md)
- [ ] Documentation updated (API docs, README, phase document)
- [ ] No critical or high-severity bugs open
- [ ] Phase document updated with implementation status
- [ ] All technical decisions documented with rationale
- [ ] Dependencies identified and documented
- [ ] Performance considerations addressed
- [ ] Security considerations addressed
- [ ] [AGENTS.md](./AGENTS.md) updated with any new agents or updated agent instructions

### Step 4 — Review and Merge

1. Create a PR for the phase branch to merge into the `development` branch.
   - PR must include:
     - Link to phase document
     - Summary of changes
     - Test results (unit, integration)
     - List of technical decisions made
     - Performance impact assessment
     - Security considerations addressed
   - PR requires approval from at least one code reviewer.

2. CI pipeline must pass before merge:
   - Build succeeds
   - All tests pass (unit, integration)
   - Code coverage meets threshold (>80%)
   - Security scan clean (no critical/high vulnerabilities)
   - Format check passes (`dotnet format --verify-no-changes`)
   - Linting passes (`trunk check`)

3. Deploy to Staging Environment:
   - Merge triggers automatic deployment to staging
   - Run smoke tests on staging
   - Perform integration testing with dependent services
   - Stakeholders validate functionality on staging
   - Document any staging issues in phase document

4. Automated Code Review:
   - Configure automated review tools:
     - GitHub Copilot Code Review (or similar AI reviewer)
     - SonarQube for code quality
     - Security scanning (Snyk, Trunk)
   - After automated tools post comments:
     - Delegate a subagent to run the `resolve-pr-comments` skill
     - Address all critical and high-severity findings
     - Document decisions for dismissed findings with rationale

### Step 5 — Post-implementation Debriefing

1. Present the status of the epic and highlight any issues or updates for the main plan, and get approval to:
   a. Merge the PR — from the project manager or relevant stakeholders.
   b. Update the main plan document with any necessary changes based on the phase implementation (this will inform the next phase and ensure that the overall plan remains accurate and up-to-date).

## Implementation Guidelines and Best Practices

- Use delegation to subagents to help with specific tasks such as writing validation plans or addressing review comments.
- Regularly update the phase document with the status of tasks and any issues or blockers encountered to ensure the team and stakeholders are informed of progress and any challenges.
- Use the phase document as a communication tool to keep everyone aligned on the goals, progress, and any changes to the plan throughout the implementation of the phase.
- Document technical decisions as they are made, not retrospectively, to preserve context and rationale.
- Always follow the validation and agent-readiness guidelines from [AGENTS.md](./AGENTS.md).
- Always create commits via the `/safe-commit` skill (runs secret scan + validation gate, then groups changes into focused commits). Never use a bare `git commit`, `--no-verify`, or push without explicit approval.
