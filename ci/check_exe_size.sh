#!/usr/bin/env bash
# Fails when the release exe is larger than the budget in ci/exe-size-budget.txt.
# Usage: ci/check_exe_size.sh <path-to-exe>
set -euo pipefail

exe="${1:?usage: check_exe_size.sh <path-to-exe>}"
budget_file="$(dirname "$0")/exe-size-budget.txt"

budget="$(tr -d '[:space:]' < "$budget_file")"
size="$(wc -c < "$exe" | tr -d '[:space:]')"

echo "exe size: ${size} bytes, budget: ${budget} bytes"
if (( size > budget )); then
  echo "::error::${exe} is $(( size - budget )) bytes over the size budget. Shrink it, or raise ci/exe-size-budget.txt in this PR and record why in DECISIONS.md."
  exit 1
fi
