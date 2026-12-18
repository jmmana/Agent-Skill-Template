#!/usr/bin/env bash
set -uo pipefail

failures=0
fail() {
  printf 'ERROR: %s\n' "$*" >&2
  failures=$((failures + 1))
}

if [[ $# -ne 1 || -z ${1:-} ]]; then
  printf 'Usage: %s <path-to-skill>\n' "${0##*/}" >&2
  exit 2
fi

skill_path=$1
if [[ ! -d $skill_path ]]; then
  fail "Skill directory does not exist: $skill_path"
  exit 1
fi

if ! skill_dir=$(cd "$skill_path" 2>/dev/null && pwd -P); then
  fail "Cannot access skill directory: $skill_path"
  exit 1
fi

skill_name=${skill_dir##*/}
skill_md="$skill_dir/SKILL.md"
if [[ ! -f $skill_md || -L $skill_md ]]; then
  fail "SKILL.md is missing or is a symbolic link."
  exit 1
fi

frontmatter=$(awk '
  function trim(value) {
    sub(/^[[:space:]]+/, "", value)
    sub(/[[:space:]]+$/, "", value)
    return value
  }
  NR == 1 { if ($0 != "---") exit 1; inside = 1; next }
  inside && $0 == "---" { closed = 1; exit }
  inside && /^name:[[:space:]]*/ { sub(/^name:[[:space:]]*/, ""); name = trim($0) }
  inside && /^description:[[:space:]]*/ { sub(/^description:[[:space:]]*/, ""); description = trim($0) }
  END {
    if (name == "\"\"" || name == "\047\047") name = ""
    if (description == "\"\"" || description == "\047\047") description = ""
    if (!closed || name == "" || description == "") exit 1
    print name
    print description
  }
' "$skill_md" 2>/dev/null) || {
  fail "SKILL.md must start with YAML frontmatter containing non-empty name and description fields."
  frontmatter=''
}

if [[ -n $frontmatter ]]; then
  skill_frontmatter_name=$(printf '%s\n' "$frontmatter" | sed -n '1p')
  case $skill_frontmatter_name in
    \"*\") skill_frontmatter_name=${skill_frontmatter_name:1:${#skill_frontmatter_name}-2} ;;
    \'*\') skill_frontmatter_name=${skill_frontmatter_name:1:${#skill_frontmatter_name}-2} ;;
  esac

  if [[ ! $skill_frontmatter_name =~ ^[a-z0-9]+(-[a-z0-9]+)*$ || ${#skill_frontmatter_name} -gt 64 ]]; then
    fail "Skill name must be 1-64 lowercase letters, numbers, and single hyphens."
  fi
  if [[ $skill_frontmatter_name != "$skill_name" ]]; then
    fail "Folder name '$skill_name' must match frontmatter name '$skill_frontmatter_name'."
  fi
fi

check_local_link() {
  local link=$1
  case $link in
    http://*|https://*|mailto:*|\#*) return ;;
    /*|~/*)
      fail "Absolute local link is not allowed: $link"
      return
      ;;
  esac
  link=${link%%\#*}
  link=${link%%\?*}
  [[ -z $link ]] && return
  local target="$skill_dir/$link"
  local resolved
  if [[ ! -e $target ]]; then
    fail "Referenced local file does not exist: $link"
  elif [[ -d $target ]]; then
    resolved=$(cd "$target" 2>/dev/null && pwd -P)
  else
    resolved="$(cd "$(dirname "$target")" 2>/dev/null && pwd -P)/${target##*/}"
  fi
  if [[ -n ${resolved:-} && $resolved != "$skill_dir" && $resolved != "$skill_dir/"* ]]; then
    fail "Referenced local file escapes the skill directory: $link"
  fi
}

markdown_link_pattern='\]\(([^ )]+)\)'
while IFS= read -r line; do
  remainder=$line
  while [[ $remainder =~ $markdown_link_pattern ]]; do
    link=${BASH_REMATCH[1]}
    match=${BASH_REMATCH[0]}
    check_local_link "$link"
    remainder=${remainder#*"$match"}
  done
done < "$skill_md"

if find "$skill_dir" -type l -print | grep . >/dev/null; then
  fail "Symbolic links are not allowed inside a skill directory."
fi

secret_pattern='-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|(api[_-]?key|token|password|secret)[[:space:]]*[:=][[:space:]]*[A-Za-z0-9_./+=-]{20,}'
absolute_path_pattern='(^|[[:space:]("])/[[:alnum:]_.-]+/|(^|[[:space:]("])~[/]|(^|[[:space:]("])/(bin|boot|dev|etc|home|lib|media|mnt|opt|proc|root|run|srv|sys|tmp|usr|var|Users|Volumes|System|private)(/|[[:space:]")]|$)'
while IFS= read -r file; do
  if grep -En "$absolute_path_pattern" "$file" >/dev/null; then
    fail "Potentially unsafe absolute path found in: ${file#"$skill_dir"/}"
  fi
  if grep -Eiq -e "$secret_pattern" "$file"; then
    fail "Possible secret or private key found in: ${file#"$skill_dir"/}"
  fi
done < <(find "$skill_dir" -type f -print)

if (( failures > 0 )); then
  printf 'Validation failed with %d error(s).\n' "$failures" >&2
  exit 1
fi

printf 'Valid skill: %s\n' "$skill_name"
