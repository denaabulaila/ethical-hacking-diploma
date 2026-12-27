#!/usr/bin/env bash
# Nmap scripts (NSE): read-only checks on a web port
# Tool: nmap | Chapter: 14
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 14 "Nmap scripts (NSE): read-only checks on a web port"

need nmap
T="${1:-127.0.0.1}"; P="${2:-8080}"; S="${3:-http-title,http-headers,http-methods}"; lab_only "$T"
[[ "$P" =~ ^[0-9,-]+$ ]] || die "Bad port: $P"
[ "$T:$P" = 127.0.0.1:8080 ] && start_site
show nmap -p "$P" --script "$S" "$T"
note "Read about a script first: nmap --script-help http-title"
