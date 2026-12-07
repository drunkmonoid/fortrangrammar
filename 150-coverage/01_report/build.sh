#!/usr/bin/env bash
# Build classify.f90 with --coverage, run the test, and report gcov.
set -uo pipefail

if ! command -v gcov >/dev/null 2>&1; then
  echo "gcov is not installed"
  exit 77
fi

src="$(cd "$(dirname "$0")" && pwd)"
fc="${FC:-gfortran}"
work="${OUT:-/tmp/fg-cov}"
mkdir -p "$work"

"$fc" --coverage -J "$work" -c "$src/classify.f90" -o "$work/classify.o"
"$fc" --coverage -J "$work" "$src/test.f90" "$work/classify.o" -o "$work/test"
(cd "$work" && ./test >/dev/null)
(cd "$src" && gcov -o "$work" classify.f90 >"$work/summary.txt")

report="$src/classify.f90.gcov"
executed=0
missed=0
never=""
while IFS= read -r line; do
  count="${line%%:*}"
  rest="${line#*:}"
  number="${rest%%:*}"
  count="${count// /}"
  number="${number// /}"
  if [[ $count == "-" || -z $number ]]; then
    continue
  fi
  if [[ $count == "#####" ]]; then
    missed=$((missed + 1))
    never="$never $number"
  elif [[ $count =~ ^[0-9]+$ ]]; then
    executed=$((executed + 1))
  fi
done <"$report"

total=$((executed + missed))
percent=$((100 * executed / total))
echo "percent $percent"
echo "never${never}"
rm -f "$src/classify.f90.gcov" "$src/classify.f90.gcda" "$src/classify.f90.gcno"
