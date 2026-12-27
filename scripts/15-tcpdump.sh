#!/usr/bin/env bash
# Read a capture, or record 20 local packets
# Tool: tcpdump | Chapter: 15
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 15 "Read a capture, or record 20 local packets"

need tcpdump
if [ "${1:-}" = "--live" ]; then
  start_site
  ( sleep 2; curl -s "$SITE/about" >/dev/null; curl -s "$SITE/login" >/dev/null; curl -s "$SITE/" >/dev/null ) &
  show as_root timeout 15 tcpdump -nn -i lo -c 20 tcp port 8080
else
  show tcpdump -nn -r "$LABS/http_login.pcap"
  note "Live capture on the loopback interface only: $ME --live"
fi
