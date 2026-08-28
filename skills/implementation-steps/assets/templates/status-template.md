# <Project> Integration — Committed vs. Remaining

**Last verified:** <YYYY-MM-DD> (read against current `<branch>` source tree <(+ local clone path if relevant)>)
**<Repo> head:** `<short-hash>` — "<commit subject>"
**Library/dependency consumed:** `<Package>` **<version>** (<bumped commit hash>, <date>, from <prev version>)
**Upstream guide cross-checked:** [`<guide-name>`](<url>) (<org/repo>)

> **What "we" means here.** <Repo> is the **consumer**. `<Upstream>` is the
> external dependency (<org/repo>, published as the `<Package>` package). This doc answers:
> *for each capability the upstream exposes, what has <Repo> committed, and what remains?*
>
> **This supersedes** any older status note in [`<older-doc>`](./<older-doc>.md) (verified <date> at `<hash>`):
> <one sentence on what changed — e.g. "the upstream blocker that blocked <X> is fixed and in the version we consume">.

---

## 0. Bottom line

> One-glance summary table. Each row is one API surface or capability. Use emoji to make status scannable:
> ✅ done · 🟡 partial · ❌ not used / not wired.

| Surface | Upstream exposes? | <Repo> committed? | Remaining |
|---|---|---|---|
| **A. <Surface A>** | ✅ `<module>` | ✅ Done — <one-line evidence> | <Minor cleanup / Nothing> |
| **B. <Surface B>** | ✅ `<module>` | 🟡 Partial — <what's there> | <what's missing> |
| **C. <Surface C>** | ✅ `<module>` | ❌ Not used (<reason>) | <conditional / opt-in wiring> |
| **<Diagnostics/etc.>** | ✅ `<module>` | ❌ Not wired — <evidence> | <surface to user> |
| **<Project-owned capability>** | n/a | ✅ <stage> done | <deferred tail> |

---

## A. <Surface A> — ✅ COMMITTED

> Describe how this surface is wired today. 2–4 sentences plus a bulleted breakdown with file:line evidence.

<2–4 sentences describing the surface and how it is wired today.>

- **<Sub-capability>** — `<Type>` (<details>).
  - `<Service>.<Method>` calls `_engine.<Call>(<args>)`
    ([`<path>`: line](../../<path>#L<line>)).
  - <Additional evidence bullet>.
- **<Sub-capability>** — <as above>.

**Status:** <one-line current state>. No remaining work beyond the minor cleanups in §<E>.

---

## B. <Surface B> — 🟡 PARTIAL (<stage> open)

> A partial surface is the most common entry point for new workstreams. Be precise about
> what exists vs. what's missing — this section directly feeds the implementation plan.

<Explain what is committed vs. what is missing.>

**What is committed:**
- `<Service>.<Method>` <does what> (<how>)
  ([`<path>`: line](../../<path>#L<line>)). <Implication>.
- <Bullet>.

**What is missing (<stage>):**
- `<Interface>` has **no <method>** — only `<existing method>`
  ([`<path>`: line](../../<path>#L<line>)). Add e.g. `<signature>`.
- <Bullet>.

**The blocker is GONE / N/A.** <If a prior blocker existed, cite the fix commit + the version bump that includes it; otherwise state plainly that there is no blocker.>

**Remaining work (consumer-only):**
1. <Step>.
2. <Step>.

---

## C. <Surface C> — ❌ NOT USED (intentional / opt-in)

> Some upstream surfaces are intentionally unused (e.g. platform-specific escape hatches).
> Explain why with evidence so nobody re-investigates it later.

<Explain why this surface exists upstream but is not consumed, with evidence (`rg` → no matches).>

**Evidence:** `rg '<symbol>' src/` → no matches. `<file>` has no `<branch>`
([`<path>`: line](../../<path>#L<line>)).

**Why this is fine for now:** <one-paragraph justification — target platform, guard, etc.>

**Remaining work (only if <condition>):**
- <Step>.

---

## D. <Diagnostics / observability> — ❌ NOT WIRED

> Available-but-unused capability that creates a UX gap (e.g. the user never learns *why*
> something fell back). High-value, low-effort to wire.

<Describe the available-but-unused capability and the UX gap it creates.>

**Evidence:**
- `rg '<symbol>' src/` → <result>.
- <file:line citation of the gap>.

**Remaining work (low effort, high UX value):**
- <Step>.

---

## E. <Project-owned tail> — ✅ <STAGE> DONE (tail deferred)

> Capabilities owned by the project itself (not the upstream dependency). List committed
> vs deferred so the plan can pick up deferred items later.

<List project-owned (not upstream) capabilities and their state. Group "committed" vs "deferred".>

**Committed:**
- **<Capability>** — <one line + file link>.
- <Bullet>.

**Remaining (deferred per plan §<n>):**
- <Bullet>.

**Minor leftovers already flagged in `<STATUS.md>`:**
- <Bullet>.

---

## F. <Merge / release step still outstanding>

<If integration/merge work is pending, describe it here.>

---

## G. Upstream-side status (for reference)

> Optional — only when an upstream clone is available. Record what the library itself
> provides so the consumer doesn't have to re-read upstream source.

<Optional — only when an upstream clone is available. Verify against the local clone at <path> @ <branch> (`<hash>`).>
**All** surfaces the consumer guide describes are implemented in source:

| Surface | Source | Notes |
|---|---|---|
| <Surface> | `<path>` | <note> |

---

## H. Recommended next steps (priority order)

> This section is the hand-off to the `plan` stage. Order by effort-to-value: cheapest
> high-value wins first, conditional/gated items last.

1. **<Highest priority>** (<§ref>) — <why>.
2. **<Next>** (<§ref>) — <why>.
3. **<Merge/release>** (<§ref>).
4. **<Cleanups>** (<§ref>).
5. **<Deferred tail>** (<§ref>).
6. *(Conditional)* **<Optional>** (<§ref>) — <gate>.

---

*Verification method: read the current `<branch>` source tree of <Repo>
(`<paths inspected>`) <and the local upstream clone `<path>` (`<modules>`),>
plus the git history of <both repos>. No claims are taken from older status docs without re-checking
against current code.*
