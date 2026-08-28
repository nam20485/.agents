---
name: orchestrate-dynamic-workflow
description: "Orchestrate a dynamic workflow by name. Reads workflow assignment instructions from the agent-instructions repository and executes the specified workflow."
---

<objective>
Orchestrate a dynamic workflow by reading assignment instructions from the agent-instructions repository and executing the specified workflow with provided inputs.
</objective>

<instructions>
You have been assigned the `orchestrate-dynamic-workflow` assignment with input variables: $workflow_name, $context.

## Input

1. $ARGUMENTS: Pass the workflow_name as the first argument.

>Example: /orchestrate-dynamic-workflow my-workflow-name

## Instructions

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

## Workflow Assignment Specific Instructions (**REQUIRED**)
[orchestrate-dynamic-workflow.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments/orchestrate-dynamic-workflow.md)

[ai-workflow-assignments.md](https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-workflow-assignments.md)

## Workflow Assignment ##

Perform the `orchestrate-dynamic-workflow` assignment with $workflow_name variable provided as input.
</instructions>
