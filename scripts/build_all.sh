#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

main() {
  if ! ensure_commands "cargo::rustup component add cargo" "rustc::rustup component add rustc"; then
    print_fail "Rust toolchain missing. Run ./scripts/check_env.sh first."
    exit 1
  fi

  local host_target
  host_target=$(rustc -vV | awk -F': ' '/host:/ {print $2}')

  local targets=("${host_target}" "x86_64-unknown-linux-gnu" "aarch64-unknown-linux-gnu")

  mkdir -p dist

  local target
  for target in "${targets[@]}"; do
    if [[ -z "$target" ]]; then
      continue
    fi

    if ! command_exists rustup || ! rustup target list --installed | grep -qx "$target"; then
      print_warn "Skipping $target (target not installed)."
      continue
    fi

    echo "Building target $target..."

    if [[ "$target" == "aarch64-unknown-linux-gnu" ]]; then
      local linker
      linker=${AARCH64_LINKER:-aarch64-linux-gnu-gcc}
      if ! command_exists "$linker"; then
        print_warn "Linker $linker not found; install an aarch64 cross toolchain or set AARCH64_LINKER."
        continue
      fi
      CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER="$linker" \
        cargo build --release --target "$target"
    else
      cargo build --release --target "$target"
    fi

    local bin_path="target/$target/release/hello-world-rs"
    if [[ -f "$bin_path" ]]; then
      local dest_dir="dist/$target"
      mkdir -p "$dest_dir"
      cp "$bin_path" "$dest_dir/"
      echo "Built artifact copied to $dest_dir/"
    else
      print_warn "Expected binary not found for $target"
    fi
  done

  echo "Builds complete. Artifacts stored under dist/."
}

main "$@"
