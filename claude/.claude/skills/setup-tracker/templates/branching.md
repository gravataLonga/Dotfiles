
### Branching

- Base branch: `{{BASE}}`. Never commit directly on `{{BASE}}`.
- Before starting new work: `git fetch`, then, on a clean `{{BASE}}` that is behind its remote,
  `git pull --ff-only`, then create the work branch from `{{BASE}}`.
- A prototype that needs the app running is built in the repo on a `prototype/<name>` branch from
  `{{BASE}}`; its verdict goes to `<tracker>/<feature>/prototypes/<name>/`.
- When committing, stage only the files you changed. Never stage untracked files or folders you did
  not create.
