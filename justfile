set shell := ["bash", "-euo", "pipefail", "-c"]

# List recipes
default:
  @just --list

# Format all files 
fmt:
  cargo fmt --all

# Check the formatting in all files without writing
fmt-check: 
  cargo fmt --all --check

# Lint everything - Warnings are Errors
clippy:
  cargo clippy --workspace --all-targets -- -D warnings

# Type check all crates and targets
check: 
  cargo check --workspace --all-targets

# Run test suite
test:
  cargo test --workspace

ci: fmt-check clippy test

# Run the signaling server (args forwarded)
server *args:
  cargo run -p signaling-server -- {{args}}

# Type check the browser crate 
web:
  cargo check --target wasm32-unknown-unknown -p client-web
