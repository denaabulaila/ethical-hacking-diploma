#!/usr/bin/env bash
# What is already known about one public address
# Tool: shodan | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 12 "What is already known about one public address"

need shodan python3-shodan
if ! shodan info >/dev/null 2>&1; then
  note "No API key yet. Create a free account at shodan.io, then run yourself:"
  note "  shodan init YOUR_KEY     (never share or upload the key)"
  exit 0
fi
show shodan info
if [ -n "${1:-}" ]; then
  confirm "Is $1 yours, or do you have written permission to study it?"
  show shodan host "$1"
else note "Next: $ME PUBLIC_IP"; fi
