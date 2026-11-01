#!/usr/bin/env bash
# PreToolUse hook (Write|Edit): checks where a file under ~/Documents/tracker may live, using
# tools/lint-layout.sh --path. For now it only logs violations to ~/.claude/hooks/check-path.log
# and never blocks the tool call.
root="$HOME/Documents/tracker"
log="$HOME/.claude/hooks/check-path.log"

path=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("file_path",""))' 2>/dev/null)
case $path in "$root"/*) ;; *) exit 0 ;; esac
[ -x "$root/tools/lint-layout.sh" ] || [ -f "$root/tools/lint-layout.sh" ] || exit 0

rel=${path#"$root"/}
if ! out=$(bash "$root/tools/lint-layout.sh" --path "$rel" 2>&1); then
  printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$out" >> "$log"
fi
exit 0
