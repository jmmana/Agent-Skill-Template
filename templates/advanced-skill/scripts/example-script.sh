#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f $1 ]]; then
  printf 'Usage: %s <text-file>\n' "${0##*/}" >&2
  exit 2
fi

printf 'Lines: '
wc -l < "$1" | tr -d '[:space:]'
printf '\n'
