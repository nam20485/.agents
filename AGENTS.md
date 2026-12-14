# Repository Guidelines

Global agent skill library: `skills/<name>/SKILL.md` trees synced in bulk
from upstream vendors, with every install recorded in `.skill-lock.json`
(source, URL, skill path, folder hash).

## Validation

| Command | Purpose |
|---------|---------|
| `./validate.sh` | The commit gate; `/safe-commit` Phase 2 runs it. Lints all markdown with markdownlint-cli2 (config `.markdownlint-cli2.jsonc`) and diffs per-rule violation counts against `.markdownlint-baseline`. Fails only when a rule category that was clean at baseline starts firing; count changes in already-firing rules pass. |
| `./validate.sh --rebaseline` | After reviewing an intentional delta (vendor sync, house-style change), accept it as the new baseline. Commit `.markdownlint-baseline` with the change. |

Secret scanning is `/safe-commit` Phase 1
(`skills/scan-uncommitted-secrets`); the repo-local allowlist is
`.secretscan-allow` — extend it for verified doc placeholders instead of
rewriting vendor files.

There is no build or test suite; the two gates above are the whole local
validation surface.

## Commit conventions

- Lowercase imperative subjects, no conventional-commit prefixes.
- Group bulk syncs by upstream source: `add <vendor> skill set`,
  `remove <vendor> skills`, `update <vendor> skills`,
  `refresh skill install lockfile`.
- Machine-local state stays gitignored: `.qwen/`, `.archive/`,
  `.acli_*_check`.
