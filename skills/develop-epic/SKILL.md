---
name: develop-epic
description: "Develops one epic from a phase of the main application plan document. Encompasses both planning and implementation by orchestrating the /plan-epic and /implement-epic-plan skills in sequence. Use when the user asks to develop a phase, build an epic end-to-end, or plan and implement a phase in one step."
---

<objective>
Develop a complete epic for a single phase of the development plan, encompassing both planning and implementation. This is a high-level orchestration skill that delegates to `/plan-epic` and `/implement-epic-plan` in sequence.
</objective>

<inputs>
- `$application_plan`: path to the main application plan document (e.g. `plan_docs/application-plan.md`)
- `$phase_num`: number — the phase number to develop from the main application plan document
</inputs>

<instructions>
You are executing the **full epic development workflow** — both planning and implementation — for a single phase of the development plan.

## Algorithm

```
$epic_plan = call_skill('/plan-epic', inputs={'$application_plan': $application_plan, '$phase_num': $phase_num})
if $epic_plan is not None:
    call_skill('/implement-epic-plan', inputs={'$epic_plan': $epic_plan})
else:
    explain_failure_with_details("Failed to create epic plan for phase " + str($phase_num))
```

## Steps

1. **Plan the Epic** — Invoke the `/plan-epic` skill with `$application_plan` and `$phase_num`.
   - This produces an approved phase epic plan document at `$epic_plan`.
   - If planning fails or is blocked, report the failure with details about what went wrong and what needs resolution before proceeding.

2. **Implement the Epic Plan** — If planning succeeded, invoke the `/implement-epic-plan` skill with `$epic_plan`.
   - This takes the approved plan through implementation, review, merge, and debriefing.

## Workflow Reference

The combined planning-and-implementation workflow is documented in [references/epic-development-workflow.md](references/epic-development-workflow.md). This is the unified reference for the full lifecycle.

## Guidelines

- Follow the AGENTS.md guidelines in [references/AGENTS.md](references/AGENTS.md) throughout both planning and implementation.
- Ensure the planning phase is fully complete and approved before starting implementation.
- If any step fails, stop and report to the user with actionable details.
- Use delegation to subagents for specific tasks within each phase.
- Document all decisions, blockers, and status updates in the phase document.
</instructions>
