# Epic Planning Workflow

> Companion document: [`epic-implementation-workflow.md`](./epic-implementation-workflow.md)

## Overview

This workflow is the **planning** half of the standard process for delivering a phase of the development plan. It takes a single phase from the main/parent plan document and produces an approved, detailed **phase epic document** — with user stories, tasks, acceptance criteria, and validation plans — and with all issues, blockers, risks, and open questions resolved.

Thorough planning here is what makes the downstream [Implementation Workflow](./epic-implementation-workflow.md) run smoothly. No code is written during this workflow.

This workflow ensures that each phase is planned and documented, and that any issues, risks, or open questions are surfaced and resolved — and properly communicated to the team and stakeholders — before implementation begins.

## Scope

This workflow **covers**:

- Seeding the project [`AGENTS.md`](./AGENTS.md) as the guiding reference for the whole process
- Analyzing a phase from the main plan document
- Creating the phase epic document and a high-level outline of its stories and tasks
- Identifying and resolving issues, blockers, risks, and open questions
- Breaking the epic into detailed, prioritized user stories and tasks
- Defining acceptance criteria (AC) and validation plans for every story
- Identifying dependencies, and considering performance and security from the design stage

This workflow **does not cover** writing code, branching, CI, review, or deployment — those belong to the [Implementation Workflow](./epic-implementation-workflow.md).

## Inputs

- The main/parent development plan document (e.g. `docs/plan.md`)
- The specific phase under consideration
- Stakeholder / user input to resolve open questions

## Outputs / Deliverables

An **approved phase epic document** (see [`phase-epic-plan-template.md`](./phase-epic-plan-template.md)) containing:

- High-level outline of the phase's stories
- Resolved issues, blockers, risks, open questions, and recorded decisions
- Detailed user stories and tasks (prioritized in implementation order, with checkboxes)
- Acceptance criteria and a validation plan for every story
- Identified dependencies (internal, external, blocking)
- Performance and security considerations

> Once the phase epic document is approved, hand off to the [Implementation Workflow](./epic-implementation-workflow.md).

## Workflow

### Step 1 — Seed the Project AGENTS.md (One-Time Bootstrap)

Before any phase-specific work, ensure the project has a live [`AGENTS.md`](./AGENTS.md) at its **root** that will guide and constrain the entire planning and implementation process. The seed for it is [`plan_docs/AGENTS.md`](./AGENTS.md).

1. Copy the seed `plan_docs/AGENTS.md` to the project root as `AGENTS.md`.
   - If a root `AGENTS.md` already exists, **merge** the seed's agent-readiness, tooling, and verification guidance into it — do **not** overwrite existing content.
   - If none exists, the copy creates it.
2. Treat the seeded `AGENTS.md` as a starting point to be grown and updated as implementation proceeds (the Implementation Workflow keeps it current).

> This is the single source of truth that every later step — planning decisions, validation plans, the Definition of Done, and CI parity — references and respects.

### Step 2 — Prework: Analyze the Phase

For each phase in the development plan, perform the following:

1. Analyze the phase from the main plan doc and:
   - Create an epic for just this phase in a **new phase markdown document** and document the high-level outline for the phase's stories and tasks.
   - Identify any issues or blockers that may affect the phase.
   - Identify risks.
   - Identify open questions that need resolution before the phase plan can be finalized.
   - Document issues / blockers / risks / questions in the phase document.
   - Ask the user and iterate until all issues and open questions are resolved.
   - Record decisions in the phase document.

### Step 3 — Full Development Plan Creation

Once the blockers / issues / risks / questions are resolved and the epic outline is finalized, move on to creating the detailed phase development plan:

1. Break the epic down into detailed user stories and tasks, prioritized in order of implementation, and add them to the markdown document (use checkboxes to indicate completion status).
   - Ensure detailed acceptance criteria (AC) are added and a validation plan is included for all stories.

## Planning Guidelines and Best Practices

- Use delegation to subagents to help with specific planning tasks such as breaking down epics into user stories, writing acceptance criteria, or creating validation plans.
- Document technical decisions as they are made, not retrospectively, to preserve context and rationale.
- Proactively identify and document dependencies early in the phase to avoid blockers during implementation.
- Consider performance and security implications from the design stage, not as an afterthought.
- Use the phase document as a communication tool to keep everyone aligned on the goals, progress, and any changes to the plan throughout the phase.
- Record decisions in the phase document as blockers/risks/questions are resolved, so the rationale is captured for the implementation phase.
