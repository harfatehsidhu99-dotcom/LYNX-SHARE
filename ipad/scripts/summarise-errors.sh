#!/usr/bin/env bash
# The errors of a log folder (CMake, compiler, linker, packaging) as Markdown: how many, in which files, and the first 60.
#   ipad/scripts/summarise-errors.sh <log folder>
set -euo pipefail
logs="${1:?usage: summarise-errors.sh <log folder>}"
errors="$(cat "$logs"/*.log 2> /dev/null | grep -E '(fatal )?error: |^CMake Error|^ld: |", referenced from:$' | grep -v '^ld: warning' | sort -u || true)"
if [[ -z "$errors" ]]; then
  echo "### No errors in the logs"
  ls "$logs"/build-*.log > /dev/null 2>&1 || echo "(there is no build log: the build did not get that far)"
  exit 0
fi
echo "### $(wc -l <<< "$errors" | tr -d ' ') distinct errors"
echo '```'
sed -nE 's/^([^:]+):[0-9]+:[0-9]+: (fatal )?error: .*/\1/p' <<< "$errors" | sort | uniq -c | sort -rn | head -40 || true
echo '```'
echo '```'
head -60 <<< "$errors" || true
echo '```'
