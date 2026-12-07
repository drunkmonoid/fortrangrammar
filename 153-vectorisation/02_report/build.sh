#!/usr/bin/env bash
# Recompile chapter 39 with the vectoriser's notes. The count is printed
# and not checked: it moves between compiler versions. The README records
# what gfortran 15.2 said.
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$src/../.." && pwd)"
fc="${FC:-gfortran}"
work="${OUT:-/tmp/fg-vec}"
mkdir -p "$work"
log="$work/vec.txt"
: >"$log"
"$fc" -O3 -fopt-info-vec-optimized -fopt-info-vec-missed -c \
  "$root/39-array-performance/01_traversal.f90" -o "$work/t.o" >>"$log" 2>&1
"$fc" -O3 -fopt-info-vec-optimized -fopt-info-vec-missed -c \
  "$root/39-array-performance/02_contiguous_argument.f90" -o "$work/c.o" >>"$log" 2>&1

optimized=$(grep -c 'loop vectorized' "$log" || true)
echo "loop vectorized $optimized"
