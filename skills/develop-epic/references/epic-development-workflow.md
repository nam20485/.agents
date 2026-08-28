# Workflow for Implementing a Phase of the Development Plan

Use the following workflow as the standard process for implementing each phase of the development plan. This workflow ensures that each phase is thoroughly planned, executed, and documented, and that any issues or updates are properly communicated to the team and stakeholders.

## Workflow for Implementing a Phase

### Prework

For each phase in the development plan, perform the following steps:

1. Analyze the Phase from the main plan doc:

- Create an epic for the just this phase in a new phase markdown document an document the high level outline for the phases stories and tasks
- identify any issues or blockers that may affect the phase
- identify risks
- identify open questions that need resoution before phase plan can be finalized
- document issues/blockers/risks/questions in the phase document
- ask user and iterate until all issues and open questions are resolved
- record decisions in the phase document

### Full Development Plan Creation

Once the blockers/issues/riscks/questions are resolved, and the epic outline is finalized, move on to the next steps for creating the detaile pahse development plan:

1. Break the epic down into detailed user stories and tasks prioritize in order of implmentaiton, and add them to the markdown document (use checkboxes to indicate completion status)

- ensure detailed AC are added and validation plan is included for all stories

### Logistics

1. Create a new brach for the phase using the naming convention dev/phase_num-phase_name (branch from `development` branch)

### Implementation

1. Implement the tasks for the phase, and update the markdown document with the status of each task
2. Update the markdown document with the status of the epic and the phase:

- what was implemented
- if anything remains
- blockers or issues that were encountered
- updates for the main parent plan document if necessary (e.g. if timelines need to be adjusted, or if any changes to the overall plan are needed based on what was learned during the phase)
- Create or update AGENTS.md file

### Definition of Done

Before creating a PR, ensure the phase meets all of the following criteria:

- [ ] All tasks completed and checked off in phase document
- [ ] All acceptance criteria met and validated
- [ ] Unit tests written and passing (>80% coverage for new code)
- [ ] Integration tests passing
- [ ] Code formatted and linted (`dotnet format`, `trunk check`)
- [ ] Agent readiness/validation steps completed and passing as per AGENTS.md
- [ ] Documentation updated (API docs, README, phase document)
- [ ] No critical or high-severity bugs open
- [ ] Phase document updated with implementation status
- [ ] All technical decisions documented with rationale
- [ ] Dependencies identified and documented
- [ ] Performance considerations addressed
- [ ] Security considerations addressed
- [ ] AGENTS.md updated with any new agents or updated agent instructions

### Review and Merge

1. Create a PR for the phase branch to merge into the `development` branch
   - PR must include:
     * Link to phase document
     * Summary of changes
     * Test results (unit, integration)
     * List of technical decisions made
     * Performance impact assessment
     * Security considerations addressed
   - PR requires approval from at least one code reviewer

2. CI pipeline must pass before merge:
   - Build succeeds
   - All tests pass (unit, integration)
   - Code coverage meets threshold (>80%)
   - Security scan clean (no critical/high vulnerabilities)
   - Format check passes (`dotnet format --verify-no-changes`)
   - Linting passes (`trunk check`)

3. Deploy to Staging Environment
   - Merge triggers automatic deployment to staging
   - Run smoke tests on staging
   - Perform integration testing with dependent services
   - Stakeholders validate functionality on staging
   - Document any staging issues in phase document

4. Automated Code Review
   - Configure automated review tools:
     * GitHub Copilot Code Review (or similar AI reviewer)
     * SonarQube for code quality
     * Security scanning (Snyk, Trunk)
   - After automated tools post comments:
     * Delegate subagent to run resolve-pr-comments skill
     * Address all critical and high-severity findings
     * Document decisions for dismissed findings with rationale

### Post-implementation Debriefing

1. Present status of the epic and highlight any issues or updates for the main plan, and get approval to:
  a. merge the PR from the project manager or relevant stakeholders
  b. update the main plan document with any necessary changes based on the phase implementation (this will inform the next phase and ensure that the overall plan remains accurate and up-to-date)

## Guidelines and Best Practices

- Use delegation to subagents to help with specific tasks such as breaking down epics into user stories, writing acceptance criteria, or creating validation plans.
- Regularly update the phase document with the status of tasks and any issues or blockers encountered to ensure that the team and stakeholders are informed of progress and any challenges.
- Use the phase document as a communication tool to keep everyone aligned on the goals, progress, and any changes to the plan throughout the implementation of the phase.
- Document technical decisions as they are made, not retrospectively, to preserve context and rationale.
- Proactively identify and document dependencies early in the phase to avoid blockers during implementation.
- Consider performance and security implications from the design stage, not as an afterthought.
- Always follow the validation and agent-readiness guidelines from AGENTS.md
