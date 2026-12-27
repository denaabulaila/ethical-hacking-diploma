#!/usr/bin/env bash
# Collect words from the training site
# Tool: cewl | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "Collect words from the training site"

need cewl
U="${1:-$SITE}"; lab_url "$U"
show cewl "$U" -d 2 -m 6 --lowercase -w "$OUT/cewl.txt"
cat "$OUT/cewl.txt"
