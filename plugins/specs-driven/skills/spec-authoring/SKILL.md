---
name: spec-authoring
description: Use when reading or writing .feature files, working anywhere under a specs/ directory, or making changes that affect product behavior. Teaches gherkin format, abstraction levels, naming, and the index.md catalog discipline.
---

# Spec-driven authoring

Specs are the source of truth for product behavior. Code matches specs, not the other way around. Before coding a behavior change: write or update a spec, derive tests from it, then implement.

## The index.md catalog (read this first)

Every `specs/` tree has an `index.md` at its root. It is the **catalog** of every spec, organized by domain area (organization depends on the project). Each entry is one line:

```
- [calling-capital](contributions/calling-capital.feature) — pro-rata, subsequent close, bring-in-line, custom variants
- [penny-remainder-strategies](penny-remainder-strategies.feature) — how fractional cents distribute across partners (cross-cutting)
```

**Always:**
- Read `specs/index.md` first when answering a domain question or planning a change. Drill into individual `.feature` files only as needed.
- Update `index.md` whenever a spec is added, renamed, moved, or removed. An orphan spec (not in the index) is a bug.
- When a question's answer is valuable beyond the moment (a comparison, a derived analysis, a decision rationale), file it back as a new spec or page and link it from `index.md`. Explorations should compound.

A `glossary.md` may exist alongside `index.md` for vocabulary. The glossary is secondary — the index is navigation.

## Gherkin rules

- Specs are valid `gherkin` (`Feature`, `Background`, `Scenario`, `Given/When/Then`, `Examples`).
- No implementation details, file paths, or real variable names in specs.
- Cover happy path **and** decision boundaries and edge cases — at the appropriate level of abstraction (see below).
- Include the **Why** — for the feature, and optionally for each `Scenario`, via `Background` or a leading comment block.
- Include concrete `Examples` where it sharpens meaning.
- Use terminology consistently with `glossary.md` and other specs. If a term is new, add it to the glossary in the same change.
- When a rule applies across multiple system configurations, write **one** scenario for the business invariant rather than repeating near-identical scenarios per configuration. Use `Background` to explain mechanism differences.
- If two scenarios look nearly identical, ask: *what does the reader need to understand differently?* If the outcome is the same and only plumbing differs, collapse them.

## Levels of abstraction — never mix in one file

Structure `.feature` files across levels of abstraction so a reader can grasp the domain at a glance from the top, then drill down for detail.

### High-level (top-level directory)

Define **what** something is, **why** it exists, and enumerate the main types or variants. One or two representative scenarios per type that convey the core behavior. Nothing more.

### Low-level (subdirectory)

Cover specific edge cases, decision boundaries, and detailed behaviors. Each file focuses on a single concern. Place under a subdirectory named after the parent feature.

```
specs/
├── index.md
├── glossary.md
├── contributions/
│   ├── calling-capital.feature                    ← high-level: what it is, main variants
│   └── calling-capital-features/
│       └── split-capital-call-contributions-over-100-percent-to-contributions-outside-commitment.feature
└── penny-remainder-strategies.feature             ← cross-cutting concern at top level
```

### Cross-cutting concerns (top-level directory)

Behaviors that apply across multiple features (rounding, currency handling, auth, retry semantics) live as their own top-level feature files, separate from the features they apply to.

## Naming

File names are the primary discovery mechanism — both for humans scanning a directory and for an LLM navigating via progressive disclosure from `index.md`. Names must be explicit and self-describing so a reader can decide whether to open a file without opening it.

- lowercase kebab-case: `calling-capital.feature`, not `cc.feature` or `CallingCapital.feature`
- name files after the **behavior** they describe, not the component or system area: `split-capital-call-contributions-over-100-percent-to-contributions-outside-commitment.feature`, not `over-commitment-handler.feature`
- prefer longer descriptive names over short ambiguous ones — verbose tells you what's inside; short requires opening the file
- subdirectory names match or clearly relate to the parent feature file: `contributions/calling-capital.feature` ↔ `contributions/calling-capital-features/`

## Workflow when behavior changes

1. **Locate**: read `specs/index.md` to find relevant existing specs. Drill into them.
2. **Decide**: does this change an existing spec, or warrant a new one? If new, decide its level of abstraction (high-level domain file, low-level edge case under a subdirectory, or cross-cutting concern).
3. **Write the spec first** — even a draft. Specs are the design conversation, not documentation after the fact.
4. **Update `index.md`** if you added, renamed, or moved a file.
5. **Update `glossary.md`** if you introduced new terms.
6. **Derive tests from the spec.** Then implement.

## Health (run `/spec-lint` periodically)

A healthy spec tree has no contradictions across files, no stale claims superseded by newer behavior, no orphans (specs not in `index.md`), no missing pages for important concepts that other specs reference, no broken cross-references. Run `/spec-lint` to surface drift.
