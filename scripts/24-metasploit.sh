#!/usr/bin/env bash
# Read a web server version with an auxiliary module
# Tool: msfconsole | Chapter: 24
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 24 "Read a web server version with an auxiliary module"

need msfconsole metasploit-framework
T="${1:-127.0.0.1}"; P="${2:-8080}"; lab_only "$T"
[[ "$P" =~ ^[0-9]+$ ]] || die "Bad port: $P"
[ "$T:$P" = 127.0.0.1:8080 ] && start_site
note "Scanner module only: it reads a banner and exploits nothing. Starting takes a while."
show msfconsole -q -n -x "use auxiliary/scanner/http/http_version; set RHOSTS $T; set RPORT $P; run; exit"
note "Continue the Metasploitable 2 exercise by hand from chapter 24."
