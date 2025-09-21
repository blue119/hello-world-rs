#!/usr/bin/env bash
set -euo pipefail

TARGETS=(
  "$(rustc -vV | awk -F': ' '/host:/ {print $2}')"
  "x86_64-unknown-linux-gnu"
  "aarch64-unknown-linux-gnu"
)

main() {
  if ! command -v rustc >/dev/null 2>&1 || ! command -v cargo >/dev/null 2>&1; then
    echo "Rust toolchain missing. Run ./scripts/check_env.sh first." >&2
    exit 1
  fi

  mkdir -p dist

  for target in "${TARGETS[@]}"; do
    if [[ -z "$target" ]]; then
      continue
    fi

    if rustup target list --installed | grep -qx "$target"; then
      echo "Building target $target..."
      cargo build --release --target "$target"
      bin_path="target/$target/release/hello-world-rs"
      if [[ -f "$bin_path" ]]; then
        dest_dir="dist/$target"
        mkdir -p "$dest_dir"
        cp "$bin_path" "$dest_dir/"
        echo "Built artifact copied to $dest_dir/"
      else
        echo "Expected binary not found for $target" >&2
      fi
    else
      echo "Skipping $target (target not installed)."
    fi
  done

  echo "Builds complete. Artifacts stored under dist/."
}

main "$@"
