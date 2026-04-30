---
description: Reconcile specs with recent code changes. Diff git history against specs/ and propose updates.
---

Reconcile the `specs/` tree with recent code changes. Propose spec updates; do not apply them without confirmation.

Procedure:

1. Determine the change set. Default to changes since the last common ancestor with `main` (use `git diff $(git merge-base HEAD main)..HEAD --stat` and `git log $(git merge-base HEAD main)..HEAD`). If the user provides a different range, use that.
2. For each changed source file, identify whether the change is **behavior-bearing** (changes what the system does) or **internal** (refactor, style, test, dep bump). Skip internal changes.
3. For each behavior-bearing change, locate the corresponding spec via `specs/index.md`. If none exists, that itself is a finding.
4. For each match, propose a concrete diff to the spec — new scenario, updated `Given/When/Then`, new `Examples`, or revised `Background`. Quote the source change that motivates the spec change.
5. If new specs are needed, propose:
   - the file path (respecting abstraction levels — high-level vs subdirectory vs cross-cutting)
   - a draft `Feature:` block with `Why` and one or two scenarios
   - the corresponding `index.md` entry
6. Flag any source changes that *should* have had a spec written first, and any specs that are now contradicted by the code.

Output: a numbered list of proposed changes, each with the spec file path, the diff, and the source-change citation. End with: "Apply these? (yes / pick a subset / no)". Wait for confirmation before editing.
