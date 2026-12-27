#!/usr/bin/env bash
# The same search with ffuf
# Tool: ffuf | Chapter: 18
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 18 "The same search with ffuf"

need ffuf
U="${1:-$SITE}"; lab_url "$U"
show ffuf -u "$U/FUZZ" -w "${2:-$LABS/web.txt}" -t 5 -mc 200,301,302,403 -noninteractive
