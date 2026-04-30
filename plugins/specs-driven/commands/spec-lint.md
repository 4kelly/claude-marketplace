---
description: Health-check the specs/ tree — surface contradictions, stale claims, orphans, missing pages, and weak cross-references.
---

Audit the `specs/` tree for drift and gaps. Produce a punch list, not a fix.

Read `specs/index.md` first, then walk the `.feature` files. Check:

1. **Contradictions** — two specs that disagree on the same behavior. Cite both files and the conflicting claims.
2. **Stale claims** — scenarios that reference behavior the code no longer has, or terminology that has been renamed. Spot-check by reading the relevant source.
3. **Orphans** — `.feature` files not listed in `index.md`. Each is a bug.
4. **Missing index entries** — entries in `index.md` that point to non-existent files; or new files that should have entries.
5. **Concept gaps** — terms or concepts referenced across specs but not defined in `glossary.md` or given their own page.
6. **Weak cross-references** — places where one spec describes behavior also covered (or contradicted) by another, without a link.
7. **Abstraction-level violations** — high-level files that have drifted into edge cases, or low-level files that try to define the domain.
8. **Naming drift** — files whose names no longer describe their actual contents.

Output format: a markdown punch list grouped by category, each item citing file paths and line numbers. End with a recommended order of fixes (cheapest/highest-leverage first). Do not make changes — this is a report.
