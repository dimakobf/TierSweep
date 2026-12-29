# TierSweep

A free Windows disk tool: cleanup built on existing open source code, plus placement of files
on the right drive (fast drives for what needs speed, slow drives for the rest). It is also a
public showcase of its author's work, so the repo itself is part of the product. Keep this file
short: rules here are ones an agent must actually follow, so every line should earn its place.

## Hard rules

- **The code doesn't get worse.** CI must stay green: formatting, clippy with warnings as
  errors, tests. Never silence a lint, skip a test or loosen a CI step to make a change pass;
  an `#[allow]` needs a reason next to it.
- **The exe doesn't get bloated.** The release exe must fit the budget in
  `ci/exe-size-budget.txt`. Raising the budget is a decision: do it in the same PR, with the
  reason and the before/after size in `DECISIONS.md`. A new dependency needs the same record.
- **Confidentiality.** Nothing from the author's private or commercial projects (code, notes,
  docs, configs, names) may be copied or quoted here. Ideas from them are written fresh.
- **Other people's code.** Before using open source code or data, check its licence fits ours
  and record it in `DECISIONS.md`. Keep required licence notices.

## How to work

1. **Do what was asked.** If the task says X, do X, not a Y that seems better. If the task looks
   wrong, stop and ask instead of quietly changing it.
2. **No "while I'm here" changes.** A bug fix fixes that bug. Note other problems you spot
   (a GitHub issue or a line in `ROADMAP.md`) rather than fixing them in the same change.
3. **Reuse before you write.** Check whether a helper for the job already exists, here or in
   the libraries we already depend on, before adding a new one. No new layers, frameworks or
   patterns unless the task needs them.
4. **Respect recorded decisions.** `DECISIONS.md` holds settled calls. If one looks wrong, ask
   before overriding it, and record any new decision there with date and reason.
5. **Check the engineering rules.** Before any code change, check it against
   `docs/engineering-rules.md` §1 (clean code), every time. Principles and patterns (§2–§3) only
   when the change is bigger than one function. For non-trivial work follow the five-step cycle
   in §4: analysis, rules, draft, rules again, better draft.
6. **Verify before calling it done.** Run `cargo fmt --check`, `cargo clippy --all-targets
   --locked -- -D warnings` and `cargo test --locked`, plus a quick manual run of what changed.
   Say plainly what was and wasn't checked.
7. **Review bigger changes.** For a new file, a multi-file change or a change to how files are
   deleted or moved, run a review pass (a review subagent or a careful self-review of the diff)
   before committing. A review finding needs a concrete failure scenario; style taste alone is
   not a finding.

## Git

- One issue, one branch, one pull request. `main` only changes through pull requests with green
  CI.
- Before pushing a follow-up to a PR branch, check the PR is still open. A push to a merged
  branch succeeds silently and goes nowhere.

## Code

- **No hardcoding.** Paths, thresholds and tunable limits are named constants or settings.
- **Text in code, tests, refactoring:** see `docs/engineering-rules.md` §4–§5.

## Layout

- `src/` the tool
- `ci/` scripts and budgets used by CI
- `docs/engineering-rules.md` clean code, design principles and working practices
- `ARCHITECTURE.md` where things live, `DECISIONS.md` settled calls, `ROADMAP.md` plan
