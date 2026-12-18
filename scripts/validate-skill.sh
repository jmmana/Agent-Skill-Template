#!/usr/bin/env bash
set -euo pipefail

path="${1:-}"
file="$path/SKILL.md"
fail(){ echo "ERROR: $*" >&2; exit 1; }
[[ -n "$path" && -f "$file" ]] || fail "SKILL.md not found: $file"
head -n 1 "$file" | grep -qx -- '---' || fail "missing YAML frontmatter"
grep -Eq '^name:[[:space:]]*[a-z0-9]+([.-][a-z0-9]+)*[[:space:]]*$' "$file" || fail "invalid or missing name"
grep -Eq '^description:[[:space:]]*' "$file" || fail "missing description"
name=$(sed -n 's/^name:[[:space:]]*//p' "$file" | head -n1 | tr -d '\r')
[[ "$(basename "$path")" == "$name" || "$name" == example-* ]] || fail "folder and name do not match"
if grep -RInE 'BEGIN (RSA|OPENSSH|EC) PRIVATE KEY|AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}' "$path" --exclude=SKILL.md; then fail "possible secret detected"; fi
printf 'Valid skill: %s\n' "$path"
