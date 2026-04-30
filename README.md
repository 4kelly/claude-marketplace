# claude-marketplace

Personal Claude Code plugin marketplace.

## Install

```
/plugin marketplace add 4kelly/claude-marketplace
/plugin install specs-driven@4kelly
```

## Plugins

### specs-driven

Spec-driven development with gherkin features and an `index.md` catalog. Hooks keep code and specs in sync without per-turn prompting.

- **Skill** `spec-authoring` — gherkin format, abstraction levels, naming, index.md discipline.
- **Hooks** — auto-load the skill when reading/writing `.feature` files; remind on behavior-change prompts; nudge when source is edited but specs are not.
- **Commands** — `/spec-lint`, `/spec-query`, `/spec-sync`.

Requires `jq` on PATH for hook scripts.
