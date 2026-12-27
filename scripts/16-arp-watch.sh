#!/usr/bin/env bash
# Detect ARP spoofing (defence)
# Tool: tshark arpwatch | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 16 "Detect ARP spoofing (defence)"

note "1) Training capture: one IP claimed by two MAC addresses?"
if command -v tshark >/dev/null; then
  tshark -r "${1:-$LABS/arp_spoof.pcap}" -Y 'arp.opcode==2' -T fields -e arp.src.proto_ipv4 -e arp.src.hw_mac 2>/dev/null | sort -u |
    awk '{n[$1]++; m[$1]=m[$1]" "$2} END{for(i in n) print (n[i]>1?"ALERT ":"ok    ") i ":" m[i]}' | sort
else note "   needs tshark: sudo apt install tshark"; fi
note "2) This machine: one MAC used by several IPv4 neighbours?"
ip -4 neigh | awk '/lladdr/{for(i=1;i<NF;i++)if($i=="lladdr")k=$(i+1); n[k]++; m[k]=m[k]" "$1} END{for(i in n)if(n[i]>1){print "CHECK " i ":" m[i];f=1} if(!f)print "nothing suspicious"}'
note "Continuous monitoring: sudo apt install arpwatch ; sudo arpwatch -i eth1"
