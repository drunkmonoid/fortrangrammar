#!/usr/bin/env bash
# Oldest -std= that accepts each top-level example in chapters 01-30.
# Multi-file examples are left out: they are not one translation unit.
# @build skip and @build fail are left out, as PLAN.md says.
set -uo pipefail

root="$(cd "$(dirname "$0")/../.." && pwd)"
fc="${FC:-gfortran}"
work="${OUT:-/tmp}/std-probe"
mkdir -p "$work"

standards=(f95 f2003 f2008 f2018 f2023)
declare -A count
for std in "${standards[@]}"; do
  count[$std]=0
done
none=0
rows=()

shopt -s nullglob
for chapter in "$root"/[0-9][0-9]-*/; do
  name="$(basename "$chapter")"
  num="${name%%-*}"
  # Chapters 01-30 only. "08" is less than "31" as a string, "30" too.
  if [[ $num > 30 ]]; then
    continue
  fi
  for src in "$chapter"*.f90 "$chapter"*.F90 "$chapter"*.f; do
    rel="${src#"$root"/}"
    build="$(sed -n 's/^[[:space:]]*![[:space:]]*@build[[:space:]]*//p' "$src" | head -n 1)"
    case $build in
      skip*|fail*) continue ;;
    esac

    extra=()
    flags="$(sed -n 's/^[[:space:]]*![[:space:]]*@flags[[:space:]]*//p' "$src" | head -n 1)"
    for tok in $flags; do
      case $tok in
        -std=*) ;;
        *) extra+=("$tok") ;;
      esac
    done

    oldest=""
    for std in "${standards[@]}"; do
      if "$fc" -std="$std" -fsyntax-only -J "$work" "${extra[@]}" "$src" \
          >"$work/out" 2>&1; then
        oldest="$std"
        break
      fi
    done

    if [[ -z $oldest ]]; then
      none=$((none + 1))
      rows+=("$rel none")
    else
      count[$oldest]=$((count[$oldest] + 1))
      rows+=("$rel $oldest")
    fi
  done
done

echo "oldest standard for chapters 01-30"
for std in "${standards[@]}"; do
  printf '%s %s\n' "$std" "${count[$std]}"
done
printf 'none %s\n' "$none"
printf 'files %s\n' "${#rows[@]}"
printf '%s\n' "${rows[@]}"

if [[ $none -ne 0 ]]; then
  exit 1
fi
