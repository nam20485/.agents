#!/usr/bin/env bash
# Markdown validation gate — /safe-commit Phase 2 runs ./validate.sh.
#
# Lints every markdown file with markdownlint-cli2 and diffs per-rule
# violation counts against .markdownlint-baseline. Commits here are bulk
# upstream vendor syncs, so the pass criterion is a delta, not absolute
# cleanliness: a rule category that was clean at baseline must not start
# firing. Count changes in already-firing rules are reported but pass.
# After reviewing an intentional delta, accept it with --rebaseline.
set -uo pipefail
cd "$(dirname "$0")" || exit 2

BASELINE=".markdownlint-baseline"

if [ "${1:-}" = "--rebaseline" ]; then
  rebaseline=1
elif [ "$#" -eq 0 ]; then
  rebaseline=0
else
  echo "usage: $0 [--rebaseline]" >&2
  exit 2
fi

if ! command -v markdownlint-cli2 >/dev/null; then
  echo "markdownlint-cli2 not found on PATH (lives in ~/.local/bin on this host)" >&2
  exit 2
fi

out="$(mktemp)"
trap 'rm -f "$out"' EXIT

markdownlint-cli2 "**/*.md" "#.git" "#.archive" "#.qwen" "#node_modules" >"$out" 2>&1
rc=$?
if [ "$rc" -gt 1 ]; then
  echo "markdownlint-cli2 failed to run (exit $rc):" >&2
  cat "$out" >&2
  exit 2
fi

current="$(grep -oE 'MD[0-9]+/[a-z0-9-]+' "$out" | sort | uniq -c | awk '{print $2, $1}' | sort)"

if [ "$rebaseline" = 1 ]; then
  printf '%s\n' "$current" >"$BASELINE"
  echo "wrote $BASELINE: $(grep -c . "$BASELINE") rule categories, $(awk '{s+=$2} END {print s+0}' "$BASELINE") violations"
  exit 0
fi

if [ ! -f "$BASELINE" ]; then
  echo "$BASELINE missing — run: ./validate.sh --rebaseline" >&2
  exit 2
fi

status=0

new_rules="$(awk 'NR==FNR {base[$1]; next} NF && !($1 in base) {print $1, $2}' "$BASELINE" - <<<"$current")"
if [ -n "$new_rules" ]; then
  status=1
  echo "FAIL: new markdownlint rule categories vs $BASELINE:"
  while read -r rule count; do
    echo "  $rule ($count violations), first occurrences:"
    grep -F "$rule" "$out" | head -3 | sed 's/^/    /'
  done <<<"$new_rules"
else
  echo "no new rule categories vs $BASELINE"
fi

echo "count changes in already-firing rules (informational):"
join <(sort "$BASELINE") <(printf '%s\n' "$current" | sort) |
  awk '$2 != $3 {printf "  %s: %s -> %s\n", $1, $2, $3; n++} END {if (!n) print "  none"}'

stale="$(awk 'NR==FNR {NF && cur[$1]; next} !($1 in cur) {print $1}' <(printf '%s\n' "$current") "$BASELINE")"
if [ -n "$stale" ]; then
  echo "baseline categories no longer firing (run --rebaseline to prune):"
  printf '%s\n' "$stale" | sed 's/^/  /'
fi

total="$(awk 'NF {s+=$2} END {print s+0}' <<<"$current")"
cats="$(grep -c . <<<"$current" || true)"
if [ "$status" -eq 0 ]; then
  echo "markdown validation passed: $cats rule categories, $total violations, none new vs baseline"
else
  echo "markdown validation FAILED ($total violations); fix the new categories above, or ./validate.sh --rebaseline after review" >&2
fi
exit "$status"
