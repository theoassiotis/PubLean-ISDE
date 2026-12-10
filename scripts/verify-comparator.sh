#!/usr/bin/env bash
# Run from a dedicated Linux checkout with the locked public dependencies available.
set -euo pipefail

case "${1:-}" in
  "") mode=comparator ;;
  --independent) mode=nanoda ;;
  *) printf 'Usage: %s [--independent]\n' "$0" >&2; exit 2 ;;
esac
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
mkdir -p .lake/release-verification
log_dir=$(mktemp -d "$(pwd)/.lake/release-verification/comparator.XXXXXX")
python3 verification/check.py
# Copied caches are fine. Never write through a linked package or build directory.
for path in .lake .lake/build .lake/packages .lake/packages/* \
    .lake/packages/*/.lake .lake/packages/*/.lake/build; do
  if [[ -L "$path" ]]; then
    printf 'Use an isolated Lake directory. Found symlink %s.\n' "$path" >&2
    exit 2
  fi
done
expected_version=$(sed 's/^leanprover\/lean4:v//' lean-toolchain)
if [[ $(lean --version) != "Lean (version $expected_version,"* ]]; then
  printf 'Use Lean %s from the project pin.\n' "$expected_version" >&2
  exit 2
fi
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
cpus=$(python3 -c 'import os; limit = int(os.environ["LEAN_NUM_THREADS"]); assert limit > 0; print(",".join(map(str, sorted(os.sched_getaffinity(0))[:limit])))')
runner=(taskset -c "$cpus")
timeout_seconds=${ISDE_CHECK_TIMEOUT_SECONDS:-4200}

run() {
  local name=$1
  shift
  local rc=0
  printf '%q ' timeout "$timeout_seconds" "${runner[@]}" "$@" > "$log_dir/$name.command"
  printf '\n' >> "$log_dir/$name.command"
  timeout "$timeout_seconds" "${runner[@]}" "$@" 2>&1 | tee "$log_dir/$name.log" || rc=$?
  printf '%s\n' "$rc" > "$log_dir/$name.exit"
  return "$rc"
}

case "$mode" in
  build)
    run build lake build
    ;;
  comparator|nanoda)
    command -v bwrap >/dev/null
    # Some Cloud workers lack the mount point. Supply it inside a private
    # outer mount namespace. Lake still starts its own built-in sandbox.
    if [[ ! -d /run/user ]]; then
      runner+=(bwrap --bind / / --dev /dev --tmpfs /run --dir /run/user --)
    fi
    config=comparators/comparator.json
    if [[ "$mode" == nanoda ]]; then
      config=comparators/nanoda.json
    fi
    run "$mode" lake comparator --config "$config"
    ;;
  *)
    printf 'Unknown check mode: %s\n' "$mode" >&2
    exit 2
    ;;
esac
