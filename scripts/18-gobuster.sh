#!/usr/bin/env bash
# Find hidden paths on the training site
# Tool: gobuster | Chapter: 18
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 18 "Find hidden paths on the training site"

need gobuster
U="${1:-$SITE}"; lab_url "$U"
show gobuster dir -u "$U" -w "${2:-$LABS/web.txt}" -t 5 --no-progress
