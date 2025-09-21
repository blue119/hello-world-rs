#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

if ! ensure_commands "cargo::rustup component add cargo" "rustc::rustup component add rustc"; then
  print_fail "Rust toolchain missing. Run ./scripts/check_env.sh to verify your setup."
  exit 1
fi

echo "Running cargo test --all-targets $*"
cargo test --all-targets "$@"
