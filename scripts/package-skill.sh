#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 || -z ${1:-} ]]; then
  printf 'Usage: %s <path-to-skill> [output-directory]\n' "${0##*/}" >&2
  exit 2
fi

skill_path=$1
if [[ ! -d $skill_path ]]; then
  printf 'Skill directory does not exist: %s\n' "$skill_path" >&2
  exit 1
fi

skill_dir=$(cd "$skill_path" && pwd -P)
skill_name=${skill_dir##*/}
script_dir=$(cd "$(dirname "$0")" && pwd -P)
"$script_dir/validate-skill.sh" "$skill_dir"

output_dir=${2:-.}
mkdir -p "$output_dir"
output_dir=$(cd "$output_dir" && pwd -P)
if [[ $output_dir == "$skill_dir" || $output_dir == "$skill_dir/"* ]]; then
  printf 'Output directory must not be inside the skill directory.\n' >&2
  exit 1
fi

if ! command -v zip >/dev/null 2>&1; then
  printf 'The zip command is required to package a skill.\n' >&2
  exit 1
fi

archive="$output_dir/$skill_name.zip"
rm -f "$archive"
(
  cd "$(dirname "$skill_dir")"
  zip -qr "$archive" "$skill_name"
)
printf 'Created %s\n' "$archive"
