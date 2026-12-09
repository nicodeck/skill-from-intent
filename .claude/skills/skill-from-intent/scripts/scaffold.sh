#!/usr/bin/env bash
# Creates an intent-first skill's SKILL.md from the template, at the start of a creation.
# The description stays the template's placeholder: set-description.sh writes it at the end.
#
#   bash scaffold.sh [--replace] <skill-name>
#
#   --replace  an old skill being converted: its SKILL.md is moved to SKILL.old.md first
#
# Exit 1 on a refusal, 2 on a usage error.
set -eu

LAYER2_TITLE='# Layer 2 — Implementation'
USAGE='usage: bash scaffold.sh [--replace] <skill-name>'

fail() {
  printf '%s\n' "$1" >&2
  exit "${2:-1}"
}

replace=false
if [ "${1:-}" = '--replace' ]; then
  replace=true
  shift
fi
[ "$#" -eq 1 ] || fail "$USAGE" 2
name=$1

skill_dir=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
dir="$(dirname -- "$skill_dir")/$name"
skill_file="$dir/SKILL.md"
old_file="$dir/SKILL.old.md"

[ -e "$dir/intent.md" ] || fail "refused: $dir/intent.md does not exist"

if [ -e "$skill_file" ]; then
  if grep -Fxq -- "$LAYER2_TITLE" "$skill_file"; then
    fail "refused: $skill_file is already an intent-first skill"
  fi
  $replace || fail "refused: $skill_file already exists (use --replace to convert an old skill)"
  [ ! -e "$old_file" ] || fail "refused: $old_file already exists"
  mv -- "$skill_file" "$old_file"
  printf '%s\n' "moved: $skill_file → SKILL.old.md"
fi

# Replaces every <skill-name> with the name, taken literally (ENVIRON, not awk -v: -v expands backslashes).
NAME=$name awk '
  {
    out = ""
    line = $0
    while ((i = index(line, "<skill-name>")) > 0) {
      out = out substr(line, 1, i - 1) ENVIRON["NAME"]
      line = substr(line, i + length("<skill-name>"))
    }
    print out line
  }
' "$skill_dir/assets/template.md" > "$skill_file"
printf '%s\n' "created: $skill_file"
