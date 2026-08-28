---
name: plan-epic
description: "Plans one epic from a phase of the main application plan document. Analyzes the phase, resolves blockers/risks/questions, and produces an approved phase epic plan with user stories, tasks, acceptance criteria, and validation plans. Use when the user asks to plan a phase, create an epic plan, or break down a phase into stories and tasks."
---

<objective>
Plan a single epic phase from the main application plan document. Produce a detailed, approved phase epic plan document following the epic planning workflow.
</objective>

<inputs>
- `$application_plan`: path to the main application plan document (e.g. `plan_docs/application-plan.md`)
- `$phase_num`: number — the phase number to plan from the main application plan document
</inputs>

<outputs>
- `$epic_plan`: path to the created epic plan document (to be used as input for the `/implement-epic-plan` skill)
</outputs>

<instructions>
You are executing the **Epic Planning Workflow** for a single phase of the development plan.

## Workflow

Follow the planning workflow defined in [references/epic-planning-workflow.md](references/epic-planning-workflow.md).

### Summary of Steps

1. **Seed the Project AGENTS.md (One-Time Bootstrap)**
   - Ensure the project root has a live `AGENTS.md`. Use [references/AGENTS.md](references/AGENTS.md) as the seed.
   - If `AGENTS.md` already exists at root, merge — do not overwrite.

2. **Prework: Analyze the Phase**
   - Read the phase `$phase_num` from `$application_plan`.
   - Create a new phase markdown document using the template in [references/phase-epic-plan-template.md](references/phase-epic-plan-template.md).
   - Document the high-level outline for the phase's stories and tasks.
   - Identify issues, blockers, risks, and open questions.
   - Ask the user and iterate until all issues and open questions are resolved.
   - Record decisions in the phase document.

3. **Full Development Plan Creation**
   - Break the epic into detailed, prioritized user stories and tasks (with checkboxes).
   - Add detailed acceptance criteria (AC) and a validation plan for every story.
   - Identify dependencies, performance considerations, and security considerations.

## Output

Save the completed phase epic plan as `plan_docs/phase-{phase_num}-epic-plan.md` (or similar descriptive name). Return the path as `$epic_plan`.

## Guidelines

- Use delegation to subagents for specific planning tasks (breaking down epics, writing AC, creating validation plans).
- Document technical decisions as they are made, not retrospectively.
- Proactively identify and document dependencies early.
- Consider performance and security from the design stage.
- Use the phase document as a communication tool to keep everyone aligned.
- No code is written during this workflow — this is purely planning.
</instructions>
