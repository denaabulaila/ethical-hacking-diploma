#!/usr/bin/env bash
# Port scan: quick, full, services or udp
# Tool: nmap | Chapter: 13
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 13 "Port scan: quick, full, services or udp"

need nmap
T="${1:-127.0.0.1}"; MODE="${2:-quick}"; lab_only "$T"
[ "$T" = 127.0.0.1 ] && start_site
case "$MODE" in
  quick)    show nmap "$T" -oN "$OUT/nmap-quick.txt" ;;
  full)     show nmap -p- -T4 "$T" -oN "$OUT/nmap-full.txt" ;;
  services) show nmap -sV -sC "$T" -oN "$OUT/nmap-services.txt" ;;
  udp)      show as_root nmap -sU --top-ports 20 "$T" ;;
  *) die "Modes: quick | full | services | udp" ;;
esac
note "Usage: $ME 192.168.56.102 services"
