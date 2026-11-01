---
name: setup-tracker
description: Wire the current repo to Jonathan's out-of-repo knowledge base in ~/Documents/tracker (local markdown issue tracker, triage labels, glossary and ADRs outside the repo, CLAUDE.local.md pointers). Use when the user wants to set up the tracker, the knowledge base or the engineering skills for a repo, or says "setup-tracker". Use this instead of /setup-matt-pocock-skills, which writes docs/agents/ inside the repo.
---

# Setup tracker

Connect the repo in the current directory to `~/Documents/tracker/<repo-directory-name>/`
(`<tracker>`). The conventions live in `~/Documents/tracker/CLAUDE.md`: read it first. This skill
only applies them; it never writes `docs/agents/`, `.scratch/`, `GLOSSARY.md` or `docs/adr/` in the
repo.

## 1. Explore

- Repo root: `git rev-parse --show-toplevel`, or the current directory when it is not a git repo.
  `<repo>` is its directory name.
- `~/Documents/tracker/CLAUDE.md` exists? If not, stop: the knowledge base is missing.
- `<tracker>/agents/` and `<repo-root>/CLAUDE.local.md` already exist? If so, show them and ask
  whether to overwrite (`FORCE=1`) or stop.
- Git repo? Then find the likely base branch (`git symbolic-ref refs/remotes/origin/HEAD`,
  otherwise the current branch) and confirm it with the user. Not a git repo: no base branch.
- `git check-ignore -v CLAUDE.local.md` from the repo root (git repos only): it must be ignored by
  the global `*.local.md` rule. If not, stop and say so.

## 2. Confirm

Show the user, in one short message: the `<tracker>` path, the files about to be written, and the
base branch (or "not a git repo, no Branching section"). Wait for an OK.

## 3. Write

```
bash ~/.claude/skills/setup-tracker/render.sh <repo-root> [base-branch]
```

It renders `templates/` into `<tracker>/agents/` (`issue-tracker.md`, `triage-labels.md`,
`domain.md`, `verify-claude-local.sh`) and `<repo-root>/CLAUDE.local.md`. The `### Branching`
section and its probes are added only when a base branch is passed.

## 4. Verify, with evidence

1. `bash ~/Documents/tracker/tools/lint-layout.sh` prints `Layout OK`.
2. Git repos: `git status --porcelain` in the repo shows neither `CLAUDE.local.md` nor anything
   else new.
3. Ask before running `bash <tracker>/agents/verify-claude-local.sh`: it starts one headless
   `claude -p` session per probe (5, or 9 with Branching), which costs tokens. Show its last lines
   (`Repo state unchanged: OK`, `Result: N passed, 0 failed`). A failing probe means a rule in
   `CLAUDE.local.md` is unclear: fix the wording in the template, re-render, re-run.

## 5. Commit in the knowledge base

```
git -C ~/Documents/tracker add <repo>/agents && git -C ~/Documents/tracker commit -m "Add <repo>"
```

The pre-commit hook runs the lint again. Never commit anything in the repo itself.

## Changing the setup

The rendered `agents/*.md` are identical across repos except for the repo name. When a convention
changes, edit `templates/` here, then re-render every repo with `FORCE=1` (the base branch is in each
`CLAUDE.local.md` under `### Branching`).
