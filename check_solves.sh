#!/usr/bin/env bash
# Run every solve script and check that it prints the flag given in its WRITEUP.md.
# Challenges with decoys print the decoy too; the check only needs the real flag somewhere in the output.
cd "$(dirname "$0")"
fail=0
for dir in [0-9][0-9]-*/; do
  dir=${dir%/}
  flag=$(grep -m1 -oP '^Flag: `\K[^`]+' "$dir/WRITEUP.md")
  script=$(ls "$dir"/solve/*.py "$dir"/solve/*.sh 2>/dev/null | head -1)
  if [ -z "$script" ]; then
    echo "SKIP  $dir  (no offline solve: the answer comes from a reverse image search on the web)"
    continue
  fi
  case $script in
    *.py) run=(python3 "$(basename "$script")") ;;
    *.sh) run=(bash "$(basename "$script")") ;;
  esac
  out=$(cd "$dir/solve" && "${run[@]}" 2>&1)
  if [ -n "$flag" ] && grep -qF "$flag" <<<"$out"; then
    echo "PASS  $dir  $flag"
  else
    echo "FAIL  $dir  expected '$flag'"; echo "$out" | tail -5; fail=1
  fi
done
exit $fail
