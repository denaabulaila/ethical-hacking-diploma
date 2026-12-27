#!/usr/bin/env bash
# Run OWASP Juice Shop on this machine only
# Tool: docker | Chapter: 19
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 19 "Run OWASP Juice Shop on this machine only"

need docker docker.io
note "First run downloads the official image bkimminich/juice-shop (several hundred MB)."
confirm "Start Juice Shop on http://127.0.0.1:3000 ?"
note "Stop it with Ctrl+C."
show as_root docker run --rm -p 127.0.0.1:3000:3000 bkimminich/juice-shop
