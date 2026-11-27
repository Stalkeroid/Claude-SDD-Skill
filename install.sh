#!/bin/sh
# Installs every folder of skills/ into ~/.claude/skills of the current
# user, replacing an older copy of the same skill.
set -e
src="$(cd "$(dirname "$0")" && pwd)/skills"
dst="$HOME/.claude/skills"
mkdir -p "$dst"

for d in "$src"/*/; do
    [ -d "$d" ] || continue
    d="${d%/}"
    name="$(basename "$d")"
    rm -rf "$dst/$name"
    cp -R "$d" "$dst/$name"
done
echo "Installed into $dst"
