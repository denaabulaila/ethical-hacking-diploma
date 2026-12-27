#!/usr/bin/env bash
# Practise with Caido on the local vulnerable app
# Tool: caido | Chapter: 19
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 19 "Practise with Caido on the local vulnerable app"

need caido
start_app
note "Set the browser proxy to Caido, then visit $APP/user?q=1"
note "HTTPQL filter: req.method.eq:\"GET\" AND req.path.cont:\"user\""
show caido
