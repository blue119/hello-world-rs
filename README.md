# hello-world-rs

A tiny Rust demo that greets the current machine: it prints `Hello <host name>` and exits. Built collaboratively by **VIBE with Codex** to illustrate agent-assisted development, cross-compilation basics, and lightweight automation scripts.

## Highlights
- Zero-configuration binary: no CLI flags, always reads the system host name.
- Error-aware: fails fast with a helpful message if the host name cannot be resolved.
- Portable builds: helper scripts package host and optional cross-target binaries into `dist/`.
- Automation-first workflow: quick commands for env checks, tests, and releases.

## Getting Started
1. Install Rust via [`rustup`](https://rustup.rs/).
2. Clone the repository and move into it.
3. Verify the toolchain:
   ```sh
   ./scripts/check_env.sh
   ```
4. Run the demo locally:
   ```sh
   cargo run
   ```

## Project Scripts
| Script | Purpose |
| --- | --- |
| `./scripts/check_env.sh` | Confirms `rustup`, `cargo`, `rustc`, and common cross targets (`x86_64-unknown-linux-gnu`, `aarch64-unknown-linux-gnu`). |
| `./scripts/test_all.sh` | Runs `cargo test --all-targets` with any additional flags forwarded. |
| `./scripts/build_all.sh` | Builds the host binary by default; add `--all-targets` to include the common cross targets and copy artifacts into `dist/<triple>/`. |

## Development Workflow
- **Format & Lint**: `cargo fmt` and `cargo clippy --all-targets --all-features`
- **Test**: `./scripts/test_all.sh`
- **Release Build**: `./scripts/build_all.sh` (host) or `./scripts/build_all.sh --all-targets`
- **Manual Cross Build**: `cargo build --release --target <triple>`

## Contributing
See `AGENTS.md` for repository guidelines covering structure, style, testing, and pull request expectations. Contributions that keep the greeting deterministic and side-effect free are welcome.

## License
Licensed under the MIT License. See `LICENSE` (add one if you intend to redistribute).
