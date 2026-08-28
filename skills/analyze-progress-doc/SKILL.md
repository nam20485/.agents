---
name: analyze-progress-doc
description: "Analyze progress documentation for a GitHub repository, optionally based on an issue. Reads agent instruction modules for workflow assignments."
---

<objective>
Analyze progress documentation for a GitHub repository, optionally using an issue as the basis for analysis. Reads agent instruction modules to understand workflow assignments and context.
</objective>

<instructions>
## Arguments

### __repo

The repository on GitHub to analyze (optional)
If not supplied, use the repo for the current workspace or current directory.
Otherwise ask user for repo name or address

### __issue

The issue that provides the basis for the analysis (optional)
If not provided, then proceed without it and use all other info to make your analysis.

## Description

You have been assigned the `analyze-progress-doc` assignment.

## Custom Instructions Context

Read, use, and adhere to the following instructions files.

[ai-quick-reference.md](../ai_instruction_modules/ai-quick-reference.md)
[ai-terminal-management.md](../ai_instruction_modules/ai-terminal-management.md)
[ai-workflow-config.md](../ai_instruction_modules/ai-workflow-config.md)
[ai-deployment-environment.md](../ai_instruction_modules/ai-deployment-environment.md)
[ai-local-environment.md](../ai_instruction_modules/ai-local-environment.md)
[ai-testing-validation.md](../ai_instruction_modules/ai-testing-validation.md)
[ai-tools-config.md](../ai_instruction_modules/ai-tools-config.md)
[ai-task-based-workflow.md](../ai_instruction_modules/ai-task-based-workflow.md)
[ai-workflow-roles.md](../ai_instruction_modules/ai-workflow-roles.md)
[ai-workflow-assignments.md](../ai_instruction_modules/ai-workflow-assignments.md)
[ai-application-guidelines.md](../ai_instruction_modules/ai-application-guidelines.md)
[ai-new-app-template.md](../ai_instruction_modules/ai-new-app-template.md)
[ai-design-principles.md](../ai_instruction_modules/ai-design-principles.md)
[ai-instructions-aspnet-abp.md](../ai_instruction_modules/ai-instructions-aspnet-abp.md)
</instructions>
