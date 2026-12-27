#!/usr/bin/env bash
# Automatic scan of the training site with ZAP
# Tool: zaproxy | Chapter: 18
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 18 "Automatic scan of the training site with ZAP"

need zaproxy
U="${1:-$SITE}"; lab_url "$U"
show zaproxy -cmd -port 8090 -quickurl "$U" -quickprogress -quickout "$OUT/zap-report.html"
[ -s "$OUT/zap-report.html" ] || die "ZAP did not write a report."
note "Report: $OUT/zap-report.html"
