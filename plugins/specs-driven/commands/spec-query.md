---
description: Ask a question against the specs. Synthesize an answer with citations; offer to file the answer back as a new page if it's worth keeping.
argument-hint: <question>
---

Answer the user's question using the `specs/` tree as the source of truth.

Question: $ARGUMENTS

Procedure:

1. Read `specs/index.md` first. Identify pages relevant to the question.
2. Read those pages. If they cite a `glossary.md` term, read the glossary entry.
3. Synthesize an answer. **Cite every claim** with `path/to/file.feature:line` so the user can verify.
4. Pick the right form for the answer — prose, comparison table, decision matrix, list — whichever makes the answer clearest.
5. If the spec tree doesn't contain the answer, say so explicitly. Do not invent. Suggest which spec(s) would need to exist for this question to be answerable, and offer to draft them.

After answering, ask: **"This explanation is worth keeping — should I file it back as a new page in `specs/` and add it to `index.md`?"** If yes, the user picks a path; you write the page and update the index. Skip this step for trivial lookups.
