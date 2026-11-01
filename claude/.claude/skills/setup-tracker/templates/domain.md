# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring the codebase.

## Location override

Domain docs live **outside the repo**, in `~/Documents/tracker/{{REPO}}/` (referred to below as `<tracker>`).
This directory is outside the git checkout: nothing here is committed, and it is per developer.

Wherever a skill mentions the repo-root `GLOSSARY.md` or `docs/adr/`, use these paths instead:

| Skill default         | Use instead          |
| --------------------- | -------------------- |
| `GLOSSARY.md` (root)  | `<tracker>/GLOSSARY.md` |
| `docs/adr/`           | `<tracker>/adr/`      |

Never create `GLOSSARY.md` or `docs/adr/` inside the repo.

## Before exploring, read these

- **`<tracker>/GLOSSARY.md`**
- **`<tracker>/adr/`**: read ADRs that touch the area you're about to work in.

If any of these files don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates them lazily when terms or decisions actually get resolved.

## File structure

Single-context:

```
<tracker>/
├── GLOSSARY.md
├── adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
├── agents/
└── <feature-slug>/
```

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a refactor proposal, a hypothesis, a test name), use the term as defined in `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
