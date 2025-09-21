#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

main() {
  local missing=0

  ensure_commands \
    "rustup::https://rustup.rs" \
    "cargo::rustup component add cargo" \
    "rustc::rustup component add rustc" || missing=1

  if command_exists rustc; then
    local host_triple
    host_triple=$(rustc -vV | awk -F': ' '/host:/ {print $2}')
    if [[ -n "${host_triple:-}" ]]; then
      if rustup target list --installed | grep -qx "$host_triple"; then
        print_pass "Active toolchain supports host target $host_triple"
      else
        print_warn "Host target $host_triple not installed. Run: rustup target add $host_triple"
        missing=1
      fi
    else
      print_warn "Could not determine host triple from rustc"
    fi
  fi

  if command_exists rustup; then
    local needed_targets=("x86_64-unknown-linux-gnu" "aarch64-unknown-linux-gnu")
    local target
    for target in "${needed_targets[@]}"; do
      if rustup target list --installed | grep -qx "$target"; then
        print_pass "Cross target available: $target"
      else
        print_warn "Optional cross target missing: $target (install with rustup target add $target)"
      fi
    done
  fi

  if [[ $missing -eq 0 ]]; then
    print_pass "Environment ready. Run: cargo test --all-targets && cargo run"
    exit 0
  else
    print_fail "Resolve the items above before building."
    exit 1
  fi
}

main "$@"
