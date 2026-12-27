#!/usr/bin/env bash
# Web server check on the training site
# Tool: nikto | Chapter: 18
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 18 "Web server check on the training site"

need nikto
U="${1:-$SITE}"; lab_url "$U"
show nikto -h "$U" -maxtime 90s -ask no
note "Verify every line by hand: some findings are false positives."
