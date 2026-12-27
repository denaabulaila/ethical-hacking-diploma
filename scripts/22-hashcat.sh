#!/usr/bin/env bash
# The same hashes with Hashcat: dictionary, then mask
# Tool: hashcat | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "The same hashes with Hashcat: dictionary, then mask"

need hashcat
H="$OUT/hashes-hc.txt"; for p in abc123 falcon; do printf '%s' "$p" | md5sum | cut -d' ' -f1; done > "$H"
show hashcat -m 0 -a 0 --potfile-disable --quiet "$H" "$LABS/small.txt"
note "Mask: three letters + three digits"
show hashcat -m 0 -a 3 --potfile-disable --quiet "$H" '?l?l?l?d?d?d'
note "Now compare speeds with a slow hash: python3 $LABS/hash_lab.py"
