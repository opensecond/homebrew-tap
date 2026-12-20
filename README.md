# OpenSecond Homebrew Tap

Homebrew formulae for [OpenSecond](https://github.com/opensecond) command-line tools.

## Install

```bash
brew install opensecond/tap/opensecond-memory
```

Or tap first:

```bash
brew tap opensecond/tap
brew install opensecond-memory
```

## Formulae

- `opensecond-memory` — Standalone local-first AI agent memory and MCP server ([`opensecond/memory`](https://github.com/opensecond/memory)).

The formula installs prebuilt `v0.1.0` binaries for macOS (Apple Silicon & Intel) and Linux (arm64 & x64) with SHA-256 verification and no Rust/Cargo build requirement. Checksums are stamped from release `SHA256SUMS.txt` using `scripts/update-homebrew-formula.py` in `opensecond/memory`.
