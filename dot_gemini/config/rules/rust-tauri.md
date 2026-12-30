---
trigger: glob
globs: "*.rs, Cargo.toml, tauri.conf.json"
---
# Rust & Tauri Conventions
- No `.unwrap()` or `.expect()` in production paths; propagate typed errors (`thiserror` for libs, `anyhow` for app binaries).
- Keep Tauri IPC commands thin: validate inputs, delegate to pure Rust domain modules, return serializable `Result<T, String/Error>`.
- Gate verification on `cargo fmt --check && cargo clippy --all-targets -- -D warnings && cargo test`.
