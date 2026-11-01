#!/usr/bin/env bash
# Renders the /setup-tracker templates for one repo.
#
#   render.sh <repo-checkout-dir> [base-branch]
#
# Writes ~/Documents/tracker/<repo>/agents/{issue-tracker,triage-labels,domain}.md and
# verify-claude-local.sh, and <repo-checkout-dir>/CLAUDE.local.md. Pass base-branch only when the
# repo is a git repo; it adds the Branching section and its probes. Refuses to overwrite existing
# files unless FORCE=1.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
tpl=$here/templates
checkout=$(cd "${1:?usage: render.sh <repo-checkout-dir> [base-branch]}" && pwd)
base=${2:-}
repo=$(basename "$checkout")
tracker_root=$HOME/Documents/tracker
agents=$tracker_root/$repo/agents

[ -f "$tracker_root/CLAUDE.md" ] || { echo "no knowledge base at $tracker_root" >&2; exit 1; }
case $repo in agents | scripts | archive | tools | .claude) echo "reserved name: $repo" >&2; exit 1 ;; esac

git=0
git -C "$checkout" rev-parse --is-inside-work-tree >/dev/null 2>&1 && git=1
if [ "$git" = 1 ] && [ -z "$base" ]; then echo "git repo: pass the base branch" >&2; exit 1; fi
if [ "$git" = 0 ] && [ -n "$base" ]; then echo "not a git repo: no base branch" >&2; exit 1; fi

targets=("$agents/issue-tracker.md" "$agents/triage-labels.md" "$agents/domain.md"
  "$agents/verify-claude-local.sh" "$checkout/CLAUDE.local.md")
if [ "${FORCE:-0}" != 1 ]; then
  for t in "${targets[@]}"; do [ -e "$t" ] && { echo "exists: $t (FORCE=1 to overwrite)" >&2; exit 1; }; done
fi

mkdir -p "$agents"

# subst <template> <output>: fills {{REPO}}, {{CHECKOUT}}, {{GIT}}, {{BASE}} and the optional blocks
subst() {
  REPO=$repo CHECKOUT=$checkout GIT=$git BASE=$base TPL=$tpl python3 - "$1" "$2" <<'EOF'
import os, sys
src, dst = sys.argv[1:]
e = os.environ
s = open(src).read()
blocks = {"BRANCHING": "branching.md", "BRANCH_PROBES": "branch-probes.sh"}
for key, name in blocks.items():
    s = s.replace("{{%s}}" % key, open(os.path.join(e["TPL"], name)).read() if e["BASE"] else "")
for key in ("REPO", "CHECKOUT", "GIT", "BASE"):
    s = s.replace("{{%s}}" % key, e[key])
open(dst, "w").write(s)
EOF
}

for f in issue-tracker.md triage-labels.md domain.md verify-claude-local.sh; do
  subst "$tpl/$f" "$agents/$f"
done
chmod +x "$agents/verify-claude-local.sh"
subst "$tpl/CLAUDE.local.md" "$checkout/CLAUDE.local.md"

printf '%s\n' "${targets[@]}"
