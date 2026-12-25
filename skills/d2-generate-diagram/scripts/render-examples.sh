#!/usr/bin/env bash
# Compile every example in examples/ to SVG and PNG.
# Usage: render-examples.sh [output-dir]
# Default output: docs/d2-generate-diagram/previews in the source repository, ./previews elsewhere.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
docs="$root/../../docs/d2-generate-diagram"
if [[ -n "${1:-}" ]]; then
  out="$1"
elif [[ -d "$docs" ]]; then
  out="$docs/previews"
else
  out="$PWD/previews"
fi
mkdir -p "$out"

if ! command -v d2 >/dev/null 2>&1; then
  echo "d2 is not on PATH. Install it from https://d2lang.com/tour/install/" >&2
  exit 1
fi

shopt -s nullglob
files=("$root"/examples/*.d2)
if ((${#files[@]} == 0)); then
  echo "No .d2 files in examples/" >&2
  exit 1
fi

for src in "${files[@]}"; do
  name="$(basename "$src" .d2)"
  echo "Rendering $name"
  d2 -l tala -t 4 "$src" "$out/$name.svg"
  d2 --scale 2 -l tala -t 4 "$src" "$out/$name.png"
done

echo "Wrote previews to $out"
