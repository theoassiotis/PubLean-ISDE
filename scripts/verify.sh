#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
python3 verification/check.py
case "${1:-}" in
  --lightweight) exit 0 ;;
  "") ;;
  *) printf 'Usage: %s [--lightweight]\n' "$0" >&2; exit 2 ;;
esac
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
[[ $(lean --version) == "Lean (version 4.35.0,"* ]] || exit 2
mkdir -p .lake/release-verification
log_dir=$(mktemp -d "$(pwd)/.lake/release-verification/build.XXXXXX")
lake build > "$log_dir/build.log" 2>&1
lake build Solution > "$log_dir/solution.log" 2>&1
lake env lean --trust=0 verification/Check.lean > "$log_dir/axioms.log" 2>&1
python3 verification/check.py --axiom-log "$log_dir/axioms.log"
printf 'Verification evidence: %s\n' "$log_dir"
