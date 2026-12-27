#!/usr/bin/env bash
# Open a training capture in Wireshark
# Tool: wireshark | Chapter: 15
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 15 "Open a training capture in Wireshark"

need wireshark
F="${1:-$LABS/http_login.pcap}"; [ -f "$F" ] || die "File not found: $F"
note 'Try these filters:  http.request.method=="POST"   |   tcp.flags.syn==1 && tcp.flags.ack==0   |   arp.opcode==2'
note "Other captures: $LABS/*.pcap"
show wireshark -r "$F"
