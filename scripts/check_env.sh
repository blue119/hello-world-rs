#!/usr/bin/env bash
set -euo pipefail

pass() {
  printf "[ok] %s\n" "$1"
}

warn() {
  printf "[warn] %s\n" "$1"
}

fail() {
  printf "[fail] %s\n" "$1"
}

check_command() {
  local cmd="$1"
  local hint="$2"
  if command -v "$cmd" >/dev/null 2>&1; then
    local version
    version=$("$cmd" --version 2>/dev/null | head -n1 || echo "version unavailable")
    pass "Found $cmd ($version)"
    return 0
  else
    fail "$cmd is missing. Install via: $hint"
    return 1
  fi
}

main() {
  local missing=0

  check_command rustup "https://rustup.rs" || missing=1
  check_command cargo "rustup component add cargo" || missing=1
  check_command rustc "rustup component add rustc" || missing=1

  if command -v rustc >/dev/null 2>&1; then
    host_triple=$(rustc -vV | awk -F': ' '/host:/ {print $2}')
    if [[ -n "${host_triple:-}" ]]; then
      if rustup target list --installed | grep -qx "$host_triple"; then
        pass "Active toolchain supports host target $host_triple"
      else
        warn "Host target $host_triple not installed. Run: rustup target add $host_triple"
        missing=1
      fi
    else
      warn "Could not determine host triple from rustc"
    fi
  fi

  if command -v rustup >/dev/null 2>&1; then
    needed_targets=("x86_64-unknown-linux-gnu" "aarch64-unknown-linux-gnu")
    for target in "${needed_targets[@]}"; do
      if rustup target list --installed | grep -qx "$target"; then
        pass "Cross target available: $target"
      else
        warn "Optional cross target missing: $target (install with rustup target add $target)"
      fi
    done
  fi

  if [[ $missing -eq 0 ]]; then
    pass "Environment ready. Run: cargo test --all-targets && cargo run"
    exit 0
  else
    fail "Resolve the items above before building."
    exit 1
  fi
}

main "$@"
