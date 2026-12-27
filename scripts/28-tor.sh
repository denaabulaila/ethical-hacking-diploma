#!/usr/bin/env bash
# Start Tor and compare the visible address
# Tool: tor | Chapter: 28
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 28 "Start Tor and compare the visible address"

need tor; need curl
note "Follow your country's law and your institution's rules."
WAS=$(systemctl is-active tor@default 2>/dev/null || true)
[ "$WAS" = active ] || { confirm "Start the tor service on this machine?"; show as_root systemctl start tor; }
for _ in $(seq 30); do curl -s -m 10 --socks5-hostname 127.0.0.1:9050 https://check.torproject.org/api/ip && ok=1 && break; sleep 2; done
echo; [ -n "${ok:-}" ] || note "Tor is not connected yet. Check: journalctl -u tor@default -n 20"
note "Stop it with: sudo systemctl stop tor"
