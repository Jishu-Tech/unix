#!/usr/bin/env bash
set -euo pipefail

# directory argument (default: current directory)
dir="${1:-.}"

cd "$dir" || {
  echo "Error: cannot access directory '$dir'" >&2
  exit 1
}

shopt -s nullglob

for file in *; do
  # only process regular files
  [[ -f "$file" ]] || continue

  lower=$(echo "$file" | tr '[:upper:]' '[:lower:]')

  # skip if already lowercase
  if [[ "$file" == "$lower" ]]; then
    continue
  fi

  # warn and skip if target already exists
  if [[ -e "$lower" ]]; then
    echo "Warning: '$lower' already exists. Skipping '$file'." >&2
    continue
  fi

  mv -- "$file" "$lower"
done
