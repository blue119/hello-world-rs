# Repository Guidelines

## Greeting Behavior
This binary demonstrates a deterministic greeting that prints `Hello <host name>` to stdout. Read the machine host name via the standard library (e.g., `hostname::get()`), trim whitespace, and avoid interactive prompts so demos stay non-blocking. Fail fast with a clear error if the host name cannot be resolved; do not fall back to placeholder names.

## Project Structure & Module Organization
`Cargo.toml` at the root defines the `hello-world-rs` package. Core logic belongs in `src/main.rs`; factor helpers into additional modules inside `src/` when they grow. Keep any mock host data under `tests/fixtures/` if needed. Generated build artifacts remain in the ignored `target/` directory.

## Build, Test, and Development Commands
Run `cargo check` before commits for quick compile validation. `cargo run` executes the binary locally, greeting the current host. Produce optimized builds with `cargo build --release`, which writes to `target/release/hello-world-rs`. Enforce style through `cargo fmt` and lint with `cargo clippy --all-targets --all-features`. Optional: `cargo watch -x run` supports rapid feedback loops.

## Multi-Target Builds
Rust’s default toolchains support cross-compiling to common targets such as `x86_64-unknown-linux-gnu`, `aarch64-unknown-linux-gnu`, and `x86_64-pc-windows-msvc`. Install required target toolchains with `rustup target add <triple>` and build using `cargo build --release --target <triple>`. Store release binaries under `dist/<triple>/` when packaging distributions.

## Coding Style & Naming Conventions
Respect Rust defaults enforced by `rustfmt` (4-space indentation, 100-column width). Use snake_case for files, modules, and functions; PascalCase for structs and enums; SCREAMING_SNAKE_CASE for constants. Keep greeting composition pure and isolate host name resolution in a function such as `resolve_host_name()` for easier testing.

## Testing Guidelines
Unit tests under `#[cfg(test)] mod tests` should validate host name normalization and greeting formatting. Integration tests in `tests/` can inject mock host values (via dependency injection or environment overrides) and assert the emitted string. Run `cargo test --all-targets` before pushing. Add regression coverage for all bug fixes, especially around error paths when host name discovery fails.

## Commit & Pull Request Guidelines
Write commit subjects as short, imperative sentences (e.g., `Handle missing host name`). Reference related issues in bodies using `Refs #123` when applicable. Pull requests must summarize the greeting behavior change, list manual or automated test results, note any new build targets, and include sample outputs. Request review after CI passes and respond quickly to feedback.
