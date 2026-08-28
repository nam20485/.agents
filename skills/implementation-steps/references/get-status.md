# Stage 1: get-status

Create an integration status document that answers: *for each capability the upstream exposes,
what has this project committed, and what remains?*

## Output

`docs/plans/<project>-integration-status.md`

## Template

Start from [../assets/templates/status-template.md](../assets/templates/status-template.md).

## Process

### 1. Identify the upstream and the consumer

Determine:
- **The consumer** — the repo you're working in. What does it consume from the upstream?
- **The upstream** — the external dependency (library, package, service). Where does it live
  (NuGet package, git repo, local clone)?
- **The version consumed** — check the package reference / lockfile / csproj for the exact version.
  Note any recent version bumps (git log on the relevant config file).

### 2. Enumerate upstream surfaces

Read the upstream's source, docs, or consumer integration guide. For each capability it exposes,
note:
- The module/namespace it lives in
- The key types and methods
- Any behavioral notes (threading, timing, exceptions, lifecycle)

If a local clone of the upstream is available, read its source directly and cite file:line. If not,
read the package's docs or API reference.

### 3. Audit the consumer

For each upstream surface, determine the consumer's state. Run searches like:

```bash
rg '<TypeName>|<MethodName>' src/
```

Classify each surface as:
- **✅ COMMITTED** — fully wired and in the active code path. Cite the file:line evidence.
- **🟡 PARTIAL** — partially consumed (e.g. the engine is used but the stream is collapsed to
  one-shot). Explain exactly what exists vs. what's missing.
- **❌ NOT USED** — available upstream but never referenced. Explain *why* (intentional? platform
  gate? just not needed yet?) so nobody re-investigates it.
- **❌ NOT WIRED** — available but the hookup is missing (e.g. a callback exists but is never
  attached). This is usually a high-value, low-effort fix.

Also check for **project-owned capabilities** (features the consumer built itself, not from the
upstream). Note their state too.

### 4. Check for prior blockers

If an older status doc or STATUS.md exists, read it. Has anything changed since it was written?
Specifically:
- Were any blockers resolved upstream? (Check upstream git log / changelog.)
- Did the consumer bump to a newer version that includes fixes?
- Are any claims stale (e.g. "blocked on X" when X is now fixed)?

Record what's changed and mark the old doc as superseded.

### 5. Fill the template

Populate the status doc section by section:

1. **Header** — last verified date, repo head hash, library version, upstream guide URL.
2. **§0 Bottom line** — the summary table. One row per surface. This is the "read this first" view.
3. **§A–§F** — one section per surface, with evidence (file:line, `rg` results, commit hashes).
   Partial surfaces get a "What is committed" / "What is missing" split.
4. **§G** (optional) — upstream-side reference table (only if you read upstream source directly).
5. **§H** — recommended next steps in priority order. This feeds the `plan` stage.

### 6. Quality checks

Before finishing, verify:
- Every "committed" claim has a file:line citation.
- Every "not used" / "not wired" claim has an `rg` result showing no matches (or the specific gap).
- The "Remaining" column in §0 is actionable (not just "fix it" — say *what* to do).
- §H is ordered by effort-to-value (cheapest high-value wins first).
- No claims are taken from older docs without re-checking against current code.

## Key principles

- **Verify, don't assume.** The value of this doc is that it's been checked against current code.
  If you can't verify a claim, say so explicitly rather than guessing.
- **Cite evidence.** Every status entry should let a reader click through to the exact file:line
  and confirm it themselves.
- **Explain the "why."** For "not used" surfaces, explain why they're intentionally skipped —
  this prevents future agents from re-investigating.
- **Flag stale claims.** If an older doc says something that's no longer true, call it out
  explicitly in the "supersedes" note at the top.
