#!/usr/bin/env bash
# Writes the human's description in the frontmatter of an intent-first skill's SKILL.md.
# Written as a YAML double-quoted string, so a `:` cannot break the frontmatter.
# Only the first `description:` line inside the frontmatter (between the first two `---`) changes.
#
#   bash set-description.sh <skill-name> "<description>"
#
# Exit 1 on a refusal, 2 on a usage error.
set -eu

USAGE='usage: bash set-description.sh <skill-name> "<description>"'

fail() {
  printf '%s\n' "$1" >&2
  exit "${2:-1}"
}

[ "$#" -eq 2 ] || fail "$USAGE" 2
name=$1
description=$2

skill_dir=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
file="$(dirname -- "$skill_dir")/$name/SKILL.md"
[ -e "$file" ] || fail "refused: $file does not exist"

tmp="$file.tmp.$$"
status=0
# The description goes through ENVIRON, not awk -v: -v expands backslashes.
DESCRIPTION=$description awk '
  # YAML double-quoted string: escape backslashes and double quotes
  function yaml_escape(s,    out, i, c) {
    out = ""
    for (i = 1; i <= length(s); i++) {
      c = substr(s, i, 1)
      if (c == "\\" || c == "\"") out = out "\\"
      out = out c
    }
    return out
  }
  BEGIN { escaped = yaml_escape(ENVIRON["DESCRIPTION"]) }
  $0 == "---" { fences++ }
  fences == 1 && !replaced && index($0, "description:") == 1 {
    replaced = 1
    print "description: \"" escaped "\""
    next
  }
  { print }
  END { exit replaced ? 0 : 3 }
' "$file" > "$tmp" || status=$?

if [ "$status" -ne 0 ]; then
  rm -f -- "$tmp"
  [ "$status" -ne 3 ] || fail "refused: no description line in the frontmatter of $file"
  fail "error: could not rewrite $file"
fi

mv -- "$tmp" "$file"
printf '%s\n' "description set: $file"
