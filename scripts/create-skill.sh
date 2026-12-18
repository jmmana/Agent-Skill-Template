#!/usr/bin/env bash
set -euo pipefail

name="${1:-}"
if [[ -z "$name" || ! "$name" =~ ^[a-z0-9]+([.-][a-z0-9]+)*$ ]]; then
  echo "Usage: $0 <lowercase-kebab-case-name>" >&2
  exit 1
fi

dir="skills/$name"
if [[ -e "$dir" ]]; then
  echo "Skill already exists: $dir" >&2
  exit 1
fi
mkdir -p "$dir"/{references,scripts,examples}
cat > "$dir/SKILL.md" <<EOF
---
name: $name
description: >
  Describe what this skill does and when Claude should use it.
---

# $name

## Purpose

Describe the outcome.

## Instructions

1. Inspect context.
2. Follow the workflow.
3. Validate the result.
4. Report assumptions.
EOF
printf 'Created %s\n' "$dir"
