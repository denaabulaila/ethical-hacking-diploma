#!/usr/bin/env bash
# Start BeEF for the browser exercise
# Tool: beef-xss | Chapter: 21
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 21 "Start BeEF for the browser exercise"

need beef-xss
note "Use your own browser only, and the demo page on this machine:"
note "  http://127.0.0.1:3000/demos/basic.html      panel: http://127.0.0.1:3000/ui/panel"
note "Stop with: sudo beef-xss-stop      Defence: test a Content-Security-Policy header."
confirm "Is this an isolated lab machine?"
show as_root beef-xss-start
