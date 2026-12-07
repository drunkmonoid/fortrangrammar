#!/usr/bin/env bash
# Feed seeded byte strings to the phase 83 lexer.
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$src/../.." && pwd)"
fc="${FC:-gfortran}"
flags="${FFLAGS:--std=f2023 -Wall -Wextra -pedantic -fcheck=all -g -fbacktrace}"
work="${OUT:-/tmp/fg-fuzz}"
mkdir -p "$work"

# The lexer and its demo share one file. Keep the module.
awk 'BEGIN { keep=1 } /^program lexer_demo/ { keep=0 } keep { print }' \
  "$root/83-lexer/01_lexer.f90" > "$work/lexer_m.f90"

# shellcheck disable=SC2086
"$fc" $flags -J "$work" "$work/lexer_m.f90" "$src/fuzz.f90" -o "$work/fuzz"
"$work/fuzz"
