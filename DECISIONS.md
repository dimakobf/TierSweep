# Decisions

Record each significant decision as: date, decision, why, alternatives considered.
**Agreed** entries are settled; **proposed** ones are waiting for the author's yes.

## 1. Cleanup is the base feature, built on existing open source code

- **Date:** 2026-12-29 (agreed)
- **Decision:** the tool starts from the cleanup that open source tools already do well and
  adds drive placement on top. We take the most optimized existing implementation instead of
  writing our own.
- **Why:** basic cleanup is solved; rewriting it adds bugs and no value. Starting from the best
  one gives a baseline that the two rules in entry 3 then protect.
- **Alternatives:** placement only, with no cleanup (narrower, but not the tool the author
  wants); writing cleanup from scratch.

## 2. Rust, with `czkawka_core` as the scanning base

- **Date:** 2026-12-29 (agreed)
- **Decision:** the tool is written in Rust and uses the `czkawka_core` library (the engine of
  the Czkawka cleaner) for file scanning.
- **Why:** a small native exe with no runtime to install, and a fast, maintained scanning
  library under the MIT licence (checked on docs.rs, 2026-12-29).
- **Not done yet:** the dependency is added, with a pinned version and its effect on exe size
  recorded here, in the change that first uses it.
- **Open:** `czkawka_core` finds duplicates, empty, temporary and big files. Windows system junk
  (caches, logs, update leftovers) needs cleaning rules from somewhere else; the source of those
  rules and its licence is not chosen yet.
- **Alternatives:** forking BleachBit (the most complete rules, but Python, a larger and slower
  exe, and GPL for the whole tool); C#/.NET with our own engine (easy Windows APIs, bigger exe).

## 3. Two standing rules: code doesn't get worse, exe doesn't get bloated

- **Date:** 2026-12-29 (agreed)
- **Decision:** both are enforced by CI on every pull request, not by good intentions.
  - *Code:* `cargo fmt --check`, clippy (including the pedantic group) with warnings as errors,
    and the tests must pass.
  - *Exe:* the release exe must be no larger than the number of bytes in
    `ci/exe-size-budget.txt`.
- **Starting budget:** 1,048,576 bytes (1 MiB), a placeholder. The empty skeleton builds to
  289,136 bytes on Linux; the Windows size is unknown until the first CI run. Tighten the budget
  to the measured Windows size plus a small margin then.
- **Why:** a rule that nothing checks erodes one small exception at a time.
- **Alternatives:** tracking size only in release notes (nobody notices growth until it's large).

## 4. Name: TierSweep

- **Date:** 2026-12-29 (proposed)
- **Decision:** working name TierSweep.
- **Why:** the author's first choice, DriveSweep, is already a paid Windows cleanup utility
  (DriveSweep 1.0.0, Whistler Dynamics). A web search found no software called TierSweep, and
  "tier" names what sets the tool apart: sorting data between drive speed tiers.
- **To change it:** rename the folder, the `name` and `repository` in `Cargo.toml`, the exe name
  in `.github/workflows/ci.yml`, and the headings in the docs.

## 5. Release build settings

- **Date:** 2026-12-29 (proposed)
- **Decision:** release builds use link-time optimization, one codegen unit, `panic = "abort"`
  and stripped symbols; optimization stays at the default speed level.
- **Why:** these shrink the exe without slowing it. Optimizing for size instead (`opt-level =
  "s"`) is kept in reserve for when the budget gets tight.
- **Alternatives:** default release settings (noticeably larger exe).

## Not decided yet

- **Licence of this project.** `czkawka_core` being MIT leaves the choice open (MIT, Apache-2.0
  or GPL). Needed before the repo goes public; the rules source in entry 2 may constrain it.
- **Interface:** command line only, or a GUI (and which toolkit; a GUI is the biggest single
  threat to the size budget).
