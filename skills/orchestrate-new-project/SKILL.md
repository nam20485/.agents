---
name: orchestrate-new-project
description: "Orchestrate the creation of a new project with repo name and app docs. Coordinates project setup, application planning, and repository initialization."
---

<objective>
Orchestrate the creation of a new project by coordinating project setup, application planning, and repository initialization using instructions from the agent-instructions repository.
</objective>

<instructions>
## Inputs

- $new-repo-name: string (pass as first argument via $1)
- $app-creation-docs: list(files) (pass as second argument via $2)

## Prompt

You have been assigned the `orchestrate-new-project` assignment with inputs($new-repo-name, $app-creation-docs)

- Your custom instructions are located in the files inside of the [nam20485/agent-instructions](https://github.com/nam20485/agent-instructions) repository
- Look at the files in the `main` branch
- Start with your core instructions (linked below)
- Then follow the links to the other instruction files in that repo as required or needed.
- You will need to follow the links and read the files to understand your instructions
- Some files are **REQUIRED** and some are **OPTIONAL**
- Files marked **REQUIRED** are ALWAYS active and so must be followed and read
- Otherwise files are optionally active based on user needs and your assigned roles and workflow assignments

## Core Instructions (**REQUIRED**)
[ai-core-instructions.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-core-instructions.md)

## Creating Application Plan Specific Instructions (**REQUIRED**)
[orchestrate-new-project.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments/orchestrate-new-project.md)
[ai-workflow-assignments.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments.md)

### Sub-Assignments
These will help with the assignments included in your main assignment:
[create-app-plan.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments/create-app-plan.md)
[create-application.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments/create-application.md)
[create-project-structure.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments/create-project-structure.md)
[initialize-new-repository.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments/initialize-new-repository.md)

After reading the instructions for your workflow assignment begin orchestrating the project.
</instructions>
