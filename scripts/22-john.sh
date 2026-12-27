#!/usr/bin/env bash
# Crack two training MD5 hashes with John
# Tool: john | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "Crack two training MD5 hashes with John"

need john
H="$OUT/hashes.txt"; for p in abc123 falcon; do printf '%s' "$p" | md5sum | cut -d' ' -f1; done > "$H"
rm -f "$OUT/john.pot"
show john --format=raw-md5 --wordlist="$LABS/small.txt" --pot="$OUT/john.pot" "$H"
show john --show --format=raw-md5 --pot="$OUT/john.pot" "$H"
