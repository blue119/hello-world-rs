# hello-world-rs

A minimal Rust binary that prints `Hello <host name>` using the machine's current hostname. The project is built as a demo for agents to practice Rust fundamentals, cross-compiling, and tooling checks. Created collaboratively by VIBE with Codex to showcase agent-guided development workflows.

## Prerequisites
- Rust toolchain managed via `rustup`
- `cargo` package manager (installed with Rustup)
- Access to the hostname API on your target platform

Run the compatibility script to verify these prerequisites:

```sh
./scripts/check_env.sh
```

The script confirms `rustup`, `cargo`, `rustc`, and a set of common targets (`x86_64-unknown-linux-gnu`, `aarch64-unknown-linux-gnu`). Install missing targets with `rustup target add <triple>`.

## Quick Start

```sh
cargo run
```

The binary reads the machine hostname, trims whitespace, and prints `Hello <host name>`.

## Testing

```sh
cargo test --all-targets
```

Unit tests cover greeting formatting and hostname normalization. Add new tests when extending behavior.

## Project Scripts
- `./scripts/check_env.sh` : Verifies Rust tooling and target support.
- `./scripts/test_all.sh` : Runs `cargo test --all-targets` with any additional flags passed through.
- `./scripts/build_all.sh` : Builds a release binary for the host target by default; pass `--all-targets` to include common cross targets and copy artifacts into `dist/<triple>/`.

```sh
./scripts/test_all.sh
./scripts/build_all.sh            # host target only
./scripts/build_all.sh --all-targets
```

Ensure the required targets are installed first; missing targets are skipped with a warning.

## Cross Builds

To build for a specific target manually:

```sh
cargo build --release --target <triple>
```

Package binaries under `dist/<triple>/` if you distribute artifacts.
