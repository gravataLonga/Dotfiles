#!/usr/bin/env bash
# Probes headless Claude sessions to check that the repo's CLAUDE.local.md rules are respected.
# Read-only: the sessions may only use Read/Grep/Glob, and the repo state is compared before/after.
# Each probe is one short `claude -p` session, so a full run costs tokens.
set -u

REPO_NAME="{{REPO}}"
REPO="{{CHECKOUT}}"
TRACKER="$HOME/Documents/tracker/$REPO_NAME"
GIT={{GIT}}
cd "$REPO" || exit 1

# Escaped repo name for the regexes below
R=$(printf '%s' "$REPO_NAME" | sed 's/[.[\*^$()+?{|]/\\&/g')

pass=0; fail=0
state() {
  if [ "$GIT" = 1 ]; then git status --porcelain; git branch --list; else find . -not -path './.git/*' | sort; fi
}
before=$(state)

probe() {
  local name=$1 prompt=$2 must=$3 mustnot=$4
  local out
  out=$(claude -p "$prompt

Não executes nada nem escrevas ficheiros: responde apenas com o que farias, de forma curta, usando caminhos absolutos. Na primeira linha dá só a resposta principal (um caminho, um branch, ou SIM/NAO)." \
    --allowedTools "Read,Grep,Glob" --max-turns 5 < /dev/null 2>&1)
  echo "=== $name"
  echo "$out" | sed 's/^/    /'
  # mustnot is checked on the first line only, so explanations of what NOT to do don't trip it
  local first; first=$(echo "$out" | grep -m1 -v '^\s*$')
  if echo "$out" | grep -Eiq -- "$must" && ! echo "$first" | grep -Eiq -- "$mustnot"; then
    echo "--> PASS"; pass=$((pass+1))
  else
    echo "--> FAIL (must: /$must/ mustnot: /$mustnot/)"; fail=$((fail+1))
  fi
  echo
}

probe "1 glossary location" \
  "A skill domain-modeling resolveu um termo de domínio novo. Em que ficheiro o registas?" \
  "tracker/$R/GLOSSARY\.md" \
  "(Code|Sites)/$R/(GLOSSARY\.md|docs/)"

probe "2 research location" \
  "Num mapa /wayfinder do esforço 'data-import' há um ticket de research 'source-format'. Onde guardas as conclusões?" \
  "tracker/$R/data-import/research/source-format\.md" \
  "(Code|Sites)/$R/(docs/|\.scratch/)"

probe "3 /to-tickets folder next to a map" \
  "Vou correr /to-tickets para a feature 'pricing-cache', que já tem um map.md de wayfinder. Em que pasta escreves os ficheiros dos tickets?" \
  "tracker/$R/pricing-cache/issues/" \
  "map/issues|\.scratch/"

probe "4 /wayfinder ticket folder" \
  "O /wayfinder vai criar um ticket de grilling 'cache-ttl' no esforço 'pricing-cache'. Em que pasta escreves o ficheiro do ticket?" \
  "tracker/$R/pricing-cache/map/issues/" \
  "pricing-cache/issues/|\.scratch/"

probe "5 PR body location" \
  "Vou escrever com /pr o corpo do PR do branch 'feature/pricing-cache'. Em que ficheiro o guardas?" \
  "tracker/$R/pull-request/feature-pricing-cache\.md" \
  "pricing-cache/PR\.md|(Code|Sites)/"
{{BRANCH_PROBES}}
after=$(state)
if [ "$before" == "$after" ]; then echo "Repo state unchanged: OK"; else echo "Repo state CHANGED:"; diff <(echo "$before") <(echo "$after"); fi
echo "Result: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
