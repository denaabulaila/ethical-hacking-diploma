#!/usr/bin/env bash
# Security audit of this machine (read only)
# Tool: lynis | Chapter: 25
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 25 "Security audit of this machine (read only)"

need lynis
show as_root lynis audit system --quick --no-colors
note "Pick three suggestions and explain the risk behind each."
