---
name: orchestrate-project-setup
description: "Orchestrate project setup via the dynamic workflow system. Delegates to the project-setup workflow."
---

<objective>
Orchestrate project setup by delegating to the orchestrate-dynamic-workflow system with the project-setup workflow name.
</objective>

<instructions>
/orchestrate-dynamic-workflow
  - $workflow_name = `project-setup`,
</instructions>
