# TierSweep

A free Windows disk tool. It does the cleanup you'd expect, then goes one step further: it works
out what belongs on your fast drive and what doesn't, so the expensive space goes to the things
that benefit from it.

**Status:** just started. The repo has its rules and checks in place and no features yet. See
[ROADMAP.md](ROADMAP.md).

## Two promises

- **The code doesn't get worse.** Every change passes formatting, strict linting and tests.
- **The exe doesn't get bloated.** Every change is checked against a size budget
  ([ci/exe-size-budget.txt](ci/exe-size-budget.txt)).

## Build

Needs [Rust](https://rustup.rs); the right compiler version installs itself from
`rust-toolchain.toml`.

```
cargo build --release
```

## Documents

- [ROADMAP.md](ROADMAP.md) the plan
- [DECISIONS.md](DECISIONS.md) what was decided and why
- [ARCHITECTURE.md](ARCHITECTURE.md) where things live
- [docs/engineering-rules.md](docs/engineering-rules.md) how code is written here
