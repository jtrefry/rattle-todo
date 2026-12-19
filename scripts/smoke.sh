#!/usr/bin/env bash
# Exercise the todo binary against a temporary store.
# Usage: ./scripts/smoke.sh bazel-bin/todo
set -euo pipefail

todo_bin="${1:-todo}"
store="$(mktemp)"
# mktemp creates an empty file. Remove it so the first list hits the
# missing-file path and still prints "no tasks".
rm -f "$store"
trap 'rm -f "$store" "$store.tmp"' EXIT

export TODO_FILE="$store"

"$todo_bin" list | grep -qx 'no tasks'

"$todo_bin" add urgent renew passport >/dev/null
"$todo_bin" add buy flour >/dev/null
"$todo_bin" add low water the ferns >/dev/null

# Urgent sorts first, then normal, then low.
"$todo_bin" list | grep -q '0. \[ \] renew passport (urgent)'
"$todo_bin" list | grep -q '1. \[ \] buy flour (normal)'
"$todo_bin" list | grep -q '2. \[ \] water the ferns (low)'

"$todo_bin" finish 1 >/dev/null
"$todo_bin" rename 1 buy rye flour >/dev/null
"$todo_bin" list | grep -q 'buy rye flour'
"$todo_bin" list | grep -q '\[x\] buy rye flour'

"$todo_bin" rm 2 >/dev/null
"$todo_bin" clear >/dev/null
"$todo_bin" list | grep -q 'renew passport'
if "$todo_bin" list | grep -q 'buy rye flour'; then
    echo "clear left a finished task" >&2
    exit 1
fi

if "$todo_bin" add 'bad|title' >/dev/null 2>&1; then
    echo "pipe in a title was accepted" >&2
    exit 1
fi

echo "smoke ok"
