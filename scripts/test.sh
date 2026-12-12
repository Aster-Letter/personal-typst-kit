#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="$ROOT/build"
mkdir -p "$BUILD"

examples=(paper/main.typ working-paper/main.typ book/main.typ manual/main.typ handout/main.typ lesson/student.typ lesson/teacher.typ reading/main.typ literary/main.typ literary/centered.typ literary/poem.typ themes/teal.typ themes/ink.typ themes/warm.typ themes/blue.typ)
for example in "${examples[@]}"; do
  name="${example//\//-}"
  name="${name%.typ}"
  typst compile --root "$ROOT" "$ROOT/examples/$example" "$BUILD/$name.pdf"
  typst compile --root "$ROOT" --features html "$ROOT/examples/$example" "$BUILD/$name.html"
done

for file in "$ROOT"/tests/*.typ; do
  fixture="${file##*/}"
  case "$fixture" in package-import.typ|default-density.typ) continue ;; esac
  name="${fixture%.typ}"
  typst compile --root "$ROOT" "$ROOT/tests/$fixture" "$BUILD/$name.pdf"
  typst compile --root "$ROOT" --features html "$ROOT/tests/$fixture" "$BUILD/$name.html"
done

# Check every profile's omitted-theme default and explicit density overlays.
for profile in paper working-paper book manual handout literary; do
  densities=(default)
  if [[ "$profile" == handout ]]; then densities+=(normal compact custom); fi
  for density in "${densities[@]}"; do
    name="density-$profile-$density"
    typst compile --root "$ROOT" --input "profile=$profile" --input "density=$density" "$ROOT/tests/default-density.typ" "$BUILD/$name.pdf"
    typst compile --root "$ROOT" --features html --input "profile=$profile" --input "density=$density" "$ROOT/tests/default-density.typ" "$BUILD/$name.html"
  done
done

PACKAGE_PATH="$BUILD/packages"
bash "$ROOT/scripts/install-local.sh" "$PACKAGE_PATH"
typst compile --package-path "$PACKAGE_PATH" "$ROOT/tests/package-import.typ" "$BUILD/package-import.pdf"

for file in "$ROOT"/tests/invalid/*.typ; do
  IFS= read -r header < "$file"
  expected="${header#// expect: }"
  if [[ -z "$expected" || "$expected" == "$header" ]]; then
    printf 'Missing expected error: %s\n' "$file" >&2
    exit 1
  fi
  if log=$(typst compile --diagnostic-format short --root "$ROOT" "$file" "$BUILD/invalid.pdf" 2>&1) ||
      [[ "$log" != *"$expected"* ]]; then
    printf "Expected '%s' from %s, got: %s\n" "$expected" "$file" "$log" >&2
    exit 1
  fi
done

printf 'All personal-typst-kit tests passed.\n'
