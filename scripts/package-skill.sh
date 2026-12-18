#!/usr/bin/env bash
set -euo pipefail
path="${1:-}"
out="${2:-dist}"
[[ -f "$path/SKILL.md" ]] || { echo "Usage: $0 <skill-directory> [output-directory]" >&2; exit 1; }
mkdir -p "$out"
name=$(basename "$path")
archive="$out/$name.skill.zip"
rm -f "$archive"
(cd "$(dirname "$path")" && zip -qr "$(pwd)/$archive" "$name")
printf 'Created %s\n' "$archive"
