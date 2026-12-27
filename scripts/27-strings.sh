#!/usr/bin/env bash
# First static look at a harmless sample
# Tool: strings | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 27 "First static look at a harmless sample"

need strings binutils
F="${1:-$LABS/sample.bin}"; [ -f "$F" ] || die "File not found: $F"
show sha256sum "$F"
show strings -n 6 "$F"
note "Summary by the book's triage.py:"
show python3 "$LABS/triage.py" "$F"
