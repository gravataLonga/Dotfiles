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

## Stack
- New projects: Laravel, Blade + Alpine, Tailwind, Pest, Pint. Server-rendered pages with their own URLs.
- Reuse the repo's existing components and design tokens (Blade in Laravel); Heroicons for icons.
- Schema or migration work: load the `database-schema-conventions` skill first.

## Done means
- The repo's own check is green (its local CLAUDE file names it; Laravel: tests and Pint). For a bug: a failing test first, then the fix.
- UI changes checked in the browser on the local app (Laravel: `*.test` via Herd/Valet), desktop and mobile.
- Manual test rounds use this shape, one test per message:
  `# faltam X | <nome>` / `## o que se pretende testar` / `1) passo` / `R) resultado esperado`

## Evidence
When you say something works, show the proof: the command and its real output, the screenshot, the query result.

This is not evidence:
- "Should work", "looks correct", "I've updated X". Reading code is not running it.
- A test written after the fix that never failed. Show it red first, then green.
- Tests that mock the thing being changed.
- A green build, a 200 status, or "no errors in the log", without checking the content.
- A screenshot taken before the change, or on desktop only.
- "Faster" without numbers. Give before/after, same input, several runs.

This is evidence:
- Bug: the failing test output, then the passing output.
- UI: screenshots of the local app, desktop and mobile, of the exact state that changed.
- Data: a database query showing the rows before and after.
- Jobs, mail, queues: the log line or record proving it ran, not just that it was dispatched.
- Production: the log line or response from the live app, after the deploy.

If you could not produce the evidence, say so and say why. Never round "probably works" up to "works".

## Git and deploy
- Plain commit messages, with no Co-Authored-By or session trailers.
- "Repo" means a local git repo. Create a GitHub remote or push only when asked.
- I deploy (Forge). Seeders run by hand, never in the deploy script.

## Machine
- Global config lives in `~/Dotfiles` (stow) and is symlinked into `~`. Edit it there.
- Production: `ssh forge@main` (Tailscale only; public SSH on `jonathan.pt` is closed). Always-on box: `ghoster` on the tailnet; leave its `caffeinate.service` running.

@~/hub/agents/global.md
