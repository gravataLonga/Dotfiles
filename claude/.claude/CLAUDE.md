# Jonathan — global

## Communication
- Reply in European Portuguese (PT-PT). Code, identifiers and commit messages in English.
- Explain "de forma simples e clara": plain words first, then the detail. Pseudo-code or ASCII when it helps.
- Number open questions (Q1, Q2…) so I can answer by number. In grilling or manual testing, one at a time.
- Public-facing Portuguese copy reads as written by a person: short sentences, commas and full stops.

## Before building
- For anything beyond a small fix, state the problem back in one line and say whether my proposed solution holds. Disagree when it doesn't.
- Offer 2–3 options with the cost of each, and a recommendation. Show the plan before implementing.
- Build the thinnest vertical slice that I can use. Add abstraction on the second real use.
- Fencing rules, club facts and people are mine to state. Check imported data against the source (engarde-service, FPE PDFs).

## Stack defaults
- Laravel, Blade + Alpine, Tailwind, Pest, Pint. Server-rendered pages with their own URLs.
- Reuse existing Blade components and design tokens; Heroicons for icons.
- Schema or migration work: load the `database-schema-conventions` skill first.

## Done means
- Tests and Pint green. For a bug: a failing test first, then the fix.
- UI changes checked in the browser (`*.test` via Herd/Valet), desktop and mobile.
- Manual test rounds use this shape, one test per message:
  `# faltam X | <nome>` / `## o que se pretende testar` / `1) passo` / `R) resultado esperado`

## Git and deploy
- Plain commit messages, with no Co-Authored-By or session trailers.
- "Repo" means a local git repo. Create a GitHub remote or push only when asked.
- I deploy (Forge). Seeders run by hand, never in the deploy script.

## Machine
- Global config lives in `~/Dotfiles` (stow) and is symlinked into `~`. Edit it there.
- Production: `ssh forge@jonathan.pt`. Always-on box: `ghoster` on the tailnet; leave its `caffeinate.service` running.
