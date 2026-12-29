# Architecture

First outline; it grows as the code arrives.

## Now

One binary crate. `src/main.rs` prints the name and version. Nothing else exists yet.

## Planned shape

```
interface (CLI)  ──▶  use cases: scan → score → plan → apply  ──▶  domain: drives, files, rules
                                     │
                                     └──▶ the outside world, one owner each:
                                          filesystem changes, Windows API, Steam's files, network
```

- A **plan** is a list of file operations that can be shown to the user before any of them runs.
- Scanning comes from `czkawka_core`; placement rules are our own code and have no
  operating-system calls in them, so they can be tested with plain data.

## Checks

`.github/workflows/ci.yml` runs on Windows: format, clippy, tests, release build, then
`ci/check_exe_size.sh` against `ci/exe-size-budget.txt`. The compiler version is pinned in
`rust-toolchain.toml`.
