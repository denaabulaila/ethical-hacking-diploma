#!/usr/bin/env bash
# Generate a small pattern word list
# Tool: crunch | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "Generate a small pattern word list"

need crunch
L="${1:-7}"; PAT="${2:-Lab%%%%}"
[[ "$L" =~ ^[0-9]+$ ]] || die "Usage: $ME LENGTH PATTERN"
show crunch "$L" "$L" -t "$PAT" -o "$OUT/crunch.txt"
wc -l "$OUT/crunch.txt"; note "% = digit, @ = lower-case letter, , = upper-case letter"
