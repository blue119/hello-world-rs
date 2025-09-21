#!/usr/bin/env bash
set -euo pipefail

if ! command -v cargo >/dev/null 2>&1; then
  echo "cargo is missing. Run ./scripts/check_env.sh to verify your setup." >&2
  exit 1
fi

if ! command -v rustc >/dev/null 2>&1; then
  echo "rustc is missing. Run ./scripts/check_env.sh to verify your setup." >&2
  exit 1
fi

echo "Running cargo test --all-targets $*"
cargo test --all-targets "$@"
