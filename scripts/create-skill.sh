#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || -z ${1:-} ]]; then
  printf 'Usage: %s <skill-name>\n' "${0##*/}" >&2
  exit 2
fi

skill_name=$1
if [[ ! $skill_name =~ ^[a-z0-9]+(-[a-z0-9]+)*$ || ${#skill_name} -gt 64 ]]; then
  printf 'Invalid skill name: use 1-64 lowercase letters, numbers, and single hyphens; do not start or end with a hyphen.\n' >&2
  exit 2
fi

skill_dir="./$skill_name"
if [[ -e $skill_dir ]]; then
  printf 'Refusing to overwrite existing path: %s\n' "$skill_dir" >&2
  exit 1
fi

mkdir -p "$skill_dir"/{references,scripts,examples}
cat > "$skill_dir/SKILL.md" <<EOF
---
name: $skill_name
description: Describe what this skill does and when an agent should use it.
---

# ${skill_name//-/ }

Write focused, actionable instructions for the task this skill supports.
EOF

cat > "$skill_dir/README.md" <<EOF
# $skill_name

Describe the purpose of this skill, how to customize it, and how to install it.
EOF

printf 'Created %s\n' "$skill_dir"
