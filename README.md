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

The formula is currently pinned to the `v0.1.0` source tarball (building with `cargo`). Prebuilt release tarball URLs and SHA-256 checksums can be stamped from `SHA256SUMS.txt` once release assets publish using `scripts/update-homebrew-formula.py` in `opensecond/memory`.
