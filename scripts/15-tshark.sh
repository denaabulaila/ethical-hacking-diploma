#!/usr/bin/env bash
# Analyse the training captures from the terminal
# Tool: tshark | Chapter: 15
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 15 "Analyse the training captures from the terminal"

need tshark
show tshark -r "$LABS/http_login.pcap"
note "Form fields sent over plain HTTP:"
show tshark -r "$LABS/http_login.pcap" -Y 'http.request.method=="POST"' -T fields -e http.host -e http.request.uri -e urlencoded-form.key -e urlencoded-form.value
note "Who sends SYN packets, and how many?"
tshark -r "$LABS/syn_scan.pcap" -Y 'tcp.flags.syn==1 && tcp.flags.ack==0' -T fields -e ip.src 2>/dev/null | sort | uniq -c
