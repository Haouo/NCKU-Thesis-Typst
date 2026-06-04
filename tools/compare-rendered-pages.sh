#!/usr/bin/env sh
set -eu

baseline_dir=${1:?baseline pages directory is required}
current_dir=${2:?current pages directory is required}

if [ ! -d "$baseline_dir" ]; then
  echo "Missing visual baseline: $baseline_dir" >&2
  echo "Run 'make render-baseline' before changing layout code." >&2
  exit 2
fi

if [ ! -d "$current_dir" ]; then
  echo "Missing current render: $current_dir" >&2
  exit 2
fi

baseline_count=$(find "$baseline_dir" -maxdepth 1 -name '*.png' | wc -l | tr -d ' ')
current_count=$(find "$current_dir" -maxdepth 1 -name '*.png' | wc -l | tr -d ' ')

if [ "$baseline_count" -ne "$current_count" ]; then
  echo "Rendered page count changed: baseline=$baseline_count current=$current_count" >&2
  exit 1
fi

if [ "$baseline_count" -eq 0 ]; then
  echo "No rendered baseline pages found in $baseline_dir" >&2
  exit 2
fi

for baseline_page in "$baseline_dir"/*.png; do
  page=$(basename "$baseline_page")
  current_page="$current_dir/$page"

  if [ ! -f "$current_page" ]; then
    echo "Missing current rendered page: $page" >&2
    exit 1
  fi

  if ! cmp -s "$baseline_page" "$current_page"; then
    echo "Rendered page changed: $page" >&2
    exit 1
  fi
done

echo "Visual check passed: $baseline_count rendered pages are identical."
