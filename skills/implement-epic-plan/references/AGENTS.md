<agents>
  <learned_user_preferences>
    <item>Wants repo-visible POR/spec documents (e.g. `plan_docs/plan.md`) with requirements, acceptance criteria, validation plan, and phased development—not Cursor-internal plan files alone for approval.</item>
    <item>Does not want RFC-style planning writeups; wants a formal spec the user can see, save, and approve before implementation.</item>
    <item>Use `/home/nam20485/.agents/skills/scan-uncommitted-secrets` for pre-commit secret checks; use `/home/nam20485/.agents//skills/safe-commit` for grouped commits after a clean scan.</item>
    <item>For webhook simulator secrets, avoid new config endpoints; read `OS_WEBHOOK_SECRET` from the server process environment and inject it when serving simulator HTML.</item>
    <item>When describing fixes, distinguish uncommitted local edits from committed repo state and from what a rebuilt/running container image actually contains.</item>
  </learned_user_preferences>

  <learned_workspace_facts>
    <item>MCP `memory-graph` in `image/opencode.json` uses `@modelcontextprotocol/server-memory` with `MEMORY_FILE_PATH=/app/.memory/memory.jsonl`; compose volume `opencode-memory` persists it.</item>
    <item>OpenCode config: use `default_agent` (not `agent`); remote MCPs like `microsoft-learn` need `type: "remote"` and `enabled: true`.</item>
    <item>Compose `environment: - VAR` passes host shell env into the container; `${VAR}` adds `.env` interpolation—this project does not use `.env`.</item>
    <item>Host client scripts: `scripts/prompt.ps1`, `scripts/attach.ps1` (PowerShell thin wrappers to local `opencode`; pwsh is a host prerequisite); one-shot via `opencode run --attach <url>`, interactive via `opencode attach <url>`.</item>
  </learned_workspace_facts>

  <agent_readiness>
    <!-- Reference: https://docs.factory.ai/cli/user-guides/become-a-power-user#agent-readiness-%E2%80%94-let-your-tools-do-the-teaching -->
    <overview>
      Agent Readiness makes this project self-correcting. You must run the same verification commands that CI runs.
      If they pass locally, they pass in CI. If something is broken, you find out immediately and fix it before the task is complete.
    </overview>

    <verification_protocol>
      <description>
        For any non-trivial code change, this protocol is mandatory and must be completed before marking any task complete.
        Treat this as a hard gate, not optional guidance.
      </description>
      <non_trivial_threshold>
        Logic changes, behavior changes, refactors, dependency updates, configuration changes that affect
        runtime/build/test behavior, and any multi-file edits.
      </non_trivial_threshold>
      <steps>
        <step>Run the full verification suite (all commands in the reference table below).</step>
        <step>Fix every failure — do not skip, suppress, or work around errors.</step>
        <step>Re-run the failing check after each fix to confirm it is resolved.</step>
        <step>Repeat until all checks pass cleanly.</step>
      </steps>
      <priority>
        Prioritize fast checks. Run the build and unit tests as your standard pre-completion gate.
        Only run slow integration or end-to-end tests when explicitly required by the task.
      </priority>
    </verification_protocol>

    <verification_commands>
      <context>
        This repository uses a PowerShell validation wrapper (`scripts/validate.ps1`) that mirrors the CI `validate` workflow.
        Run all applicable commands before completing any implementation task.
        Missing local tools: `pwsh -NoProfile -File ./scripts/install-dev-tools.ps1`.
      </context>

      <command id="all" name="Full local validation">
        <description>Runs lint, secret scan, and tests — the local equivalent of the CI `validate` job (minus the Docker build).</description>
        <run>pwsh -NoProfile -File ./scripts/validate.ps1 -All</run>
        <guidance>
          Use this as the standard pre-completion gate for any non-trivial change.
          Fix every failure and re-run until clean.
        </guidance>
      </command>

      <command id="lint" name="Lint">
        <description>Code style and static analysis checks.</description>
        <run>pwsh -NoProfile -File ./scripts/validate.ps1 -Lint</run>
        <guidance>Corresponds to the `lint` CI job.</guidance>
      </command>

      <command id="scan" name="Secret scan">
        <description>Scans changed files for secrets, API keys, tokens, and PII.</description>
        <run>pwsh -NoProfile -File ./scripts/validate.ps1 -Scan</run>
        <guidance>
          Also available via `.agents/skills/scan-uncommitted-secrets`.
          Never commit real credentials.
        </guidance>
      </command>

      <command id="test" name="Tests">
        <description>Runs the full test suite (Python, Pester, Bash).</description>
        <run>pwsh -NoProfile -File ./scripts/validate.ps1 -Test</run>
        <guidance>Corresponds to the `test` CI job.</guidance>
      </command>

      <!-- Verification Command Reference -->
      <!--
        | Check             | Command                                           | Lane                | When to run              |
        |===================|===================================================|=====================|==========================|
        | All (local)       | pwsh -NoProfile -File ./scripts/validate.ps1 -All | fast_readiness      | Every task               |
        | Lint              | pwsh -NoProfile -File ./scripts/validate.ps1 -Lint| fast_readiness      | Every task               |
        | Secret scan       | pwsh -NoProfile -File ./scripts/validate.ps1 -Scan| fast_readiness      | Every task               |
        | Tests             | pwsh -NoProfile -File ./scripts/validate.ps1 -Test| fast_readiness      | Every task               |
        | Docker image build| (CI only)                                         | extended_validation | CI build job             |
      -->

      <rule>Every time a new CI workflow is added to .github/workflows/, add its equivalent local command to this reference.</rule>
    </verification_commands>

    <testing>
      <item>Full suite: `pwsh -NoProfile -File ./scripts/validate.ps1 -Test` (or `-All` for lint + scan + test).</item>
      <item>Python: `uv sync --group dev` then `uv run pytest tests/ -q`.</item>
      <item>Pester: `pwsh -NoProfile -File ./test/run-pester-tests.ps1`.</item>
    </testing>

    <pre_commit_checklist>
      <description>Complete these checks before every commit.</description>
      <item>Ran `pwsh -NoProfile -File ./scripts/validate.ps1 -All` (or the relevant `-Lint` / `-Scan` / `-Test` subset).</item>
      <item>Secret scan clean (`.agents/skills/scan-uncommitted-secrets` or `validate.ps1 -Scan`).</item>
      <item>No real API keys or tokens in committed files.</item>
    </pre_commit_checklist>

    <commit_policy>
      <description>How commits must be created in this repository.</description>
      <rule>Always commit via the `/safe-commit` skill — never use a bare `git commit`.</rule>
      <item>`/safe-commit` runs the secret scan (`scan-uncommitted-secrets`), the validation gate (`validate.ps1 -All`), then groups changes into 1–6 focused commits with meaningful messages.</item>
      <item>Never use `--no-verify` or skip hooks.</item>
      <item>Never push unless explicitly asked.</item>
      <item>If `/safe-commit` is unavailable, replicate its gates manually: run the secret scan and validation gate first, then create focused commits.</item>
    </commit_policy>

    <post_commit_monitoring>
      <description>After every commit and push, actively monitor CI/CD runs until the latest commit is green.</description>
      <steps>
        <step>Start monitoring immediately after push.</step>
        <step>Monitor in a separate terminal session or background process so implementation work continues in parallel.</step>
        <step>Poll workflow status on a short interval (for example, every 60–120 seconds) until completion.</step>
        <step>If any workflow fails, stop new feature work and immediately triage the failure.</step>
        <step>Fix the root cause, re-run local verification, push the fix, and continue this loop until workflows pass.</step>
        <step>Do not mark work complete while the latest relevant CI/CD checks are failing.</step>
      </steps>
      <cli_patterns>
        <run>gh run list --limit 5</run>
        <run>gh run watch &lt;run-id&gt;</run>
        <run>gh run view &lt;run-id&gt; --log-failed</run>
      </cli_patterns>
    </post_commit_monitoring>

    <pipeline_speed_policy>
      <description>Design workflows in two lanes so readiness feedback is fast.</description>
      <lane name="fast_readiness" blocking="true">
        Build, lint/format, unit tests. Keep this lane optimized for quick feedback and merge readiness.
      </lane>
      <lane name="extended_validation" blocking="false">
        Long-running integration suites, deep security scans, dependency audits, performance or other non-readiness scans.
      </lane>
      <rule>When adding or editing workflows, protect the fast lane from unnecessary slow steps.</rule>
    </pipeline_speed_policy>
  </agent_readiness>

  <agent_instructions>
    <item>Bootstrap entry point for the agent instruction set: core module locations, remote loading protocol, and single-source-of-truth policy.</item>
    <item>Start with Core Instructions, then follow links to other modules as the request requires.</item>
  </agent_instructions>

  <configuration>
    <item>**Branch:** `main` — change to load instructions from another branch (`optimization`, `feature/*`, or any valid branch name).</item>
    <item>Replace all `{branch}` placeholders in remote URLs with the configured branch value.</item>
  </configuration>

  <instruction_source>
    <item>**Repository:** `nam20485/agent-instructions` — `https://github.com/nam20485/agent-instructions/tree/{branch}`</item>
    <item>Remote URLs use the branch from Configuration above.</item>
    <item>The remote canonical repository is the **only** authoritative source for dynamic workflows and workflow assignments; fetch and execute from remote URLs, not local mirrors or cached plans.</item>
  </instruction_source>

  <module_registry>
    <module type="core" required="true" url="https://github.com/nam20485/agent-instructions/blob/{branch}/ai_instruction_modules/ai-core-instructions.md">Core Instructions — foundational agent behaviors and rules.</module>
    <module type="local" required="true" path="local_ai_instruction_modules/">Local AI Instructions — context-specific workspace instructions.</module>
    <module type="workflows" required="true" path="local_ai_instruction_modules/ai-dynamic-workflows.md">Dynamic Workflow Orchestration — resolve workflows from the remote canonical repository.</module>
    <module type="assignments" required="true" path="local_ai_instruction_modules/ai-workflow-assignments.md">Workflow Assignments — index of active workflow assignments by shortId.</module>
    <module type="development" required="true" path="local_ai_instruction_modules/ai-development-instructions.md">Development Instructions — shell environment, architecture, tool preferences, and repo development rules.</module>
    <module type="terminal" required="false" path="local_ai_instruction_modules/ai-terminal-commands.md">Terminal Commands — terminal operations and GitHub CLI reference.</module>
  </module_registry>

  <loading_protocol>
    <item>Read the configured branch from Configuration; if missing, use the repository default branch.</item>
    <item>Always fetch remote file contents via **raw** URLs — never use the GitHub UI URL.</item>
    <item>**URL translation:** `https://github.com/.../blob/{branch}/...` → `https://raw.githubusercontent.com/.../{branch}/...` (replace host, remove `blob/`, substitute `{branch}`).</item>
    <item>Example (`main`): `https://github.com/nam20485/agent-instructions/blob/main/ai_instruction_modules/ai-core-instructions.md` → `https://raw.githubusercontent.com/nam20485/agent-instructions/main/ai_instruction_modules/ai-core-instructions.md`</item>
  </loading_protocol>

  <tool_use_instructions>
    <tool_group id="querying_microsoft_documentation">
      <tools>microsoft_docs_search, microsoft_docs_fetch, microsoft_code_sample_search</tools>
      <item>Use for native Microsoft technologies (C#, F#, ASP.NET Core, Microsoft.Extensions, NuGet, Entity Framework, dotnet runtime).</item>
      <item>Prioritize retrieved documentation and code samples over training data, especially for newer features; check docs before writing Microsoft-related code.</item>
    </tool_group>

    <tool_group id="sequential_thinking">
      <tools>sequential_thinking</tools>
      <item>Use for all requests except the most trivial single-step tasks (minimal formatting, one-line lookups).</item>
      <item>Use when breaking down complex problems, planning design work, analyzing unclear scope, debugging systematically, making architectural decisions, or filtering irrelevant context.</item>
      <item>Supports revising prior thoughts, branching reasoning paths, and adjusting estimated step counts as complexity becomes clear.</item>
    </tool_group>

    <tool_group id="knowledge_graph_memory">
      <tools>create_entities, create_relations, add_observations, delete_entities, delete_observations, delete_relations, read_graph, search_nodes, open_nodes</tools>
      <item>Use for all requests except the most trivial single-step tasks; persist relevant user/project context for future continuity.</item>
      <item>Store user preferences, project patterns, technical decisions, recurring solutions, team context, tool/auth configuration, and environment setup details.</item>
      <item>**Entities** are named typed nodes with observations; **relations** are directed active-voice links; **observations** are atomic facts (one per observation).</item>
      <item>At task start, search or read relevant memory; after significant work, update memory with new patterns, configurations, or insights.</item>
      <item>Prefer `search_nodes` / `open_nodes` over `read_graph` unless a full-graph view is required.</item>
    </tool_group>
  </tool_use_instructions>
</agents>
