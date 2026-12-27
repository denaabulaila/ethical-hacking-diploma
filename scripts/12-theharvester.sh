#!/usr/bin/env bash
# Collect public names and hosts from open sources
# Tool: theHarvester | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 12 "Collect public names and hosts from open sources"

need theHarvester theharvester
D="${1:-example.com}"; SRC="${2:-crtsh}"; valid_domain "$D"
[ "$D" = example.com ] || confirm "Do you have written permission to study $D ?"
show theHarvester -d "$D" -b "$SRC" -l 50
note "No results is also a valid result. Try another source: $ME $D duckduckgo"
