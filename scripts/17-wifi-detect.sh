#!/usr/bin/env bash
# Detect Wi-Fi attacks in the training capture (defence)
# Tool: tshark | Chapter: 17
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 17 "Detect Wi-Fi attacks in the training capture (defence)"

need tshark
F="${1:-$LABS/wifi_attacks.pcap}"; [ -f "$F" ] || die "File not found: $F"
count() { printf '  %-28s %s\n' "$1" "$(tshark -r "$F" -Y "$2" 2>/dev/null | wc -l)"; }
count "Beacon frames"      'wlan.fc.type_subtype==8'
count "Probe requests"     'wlan.fc.type_subtype==4'
count "Deauthentication"   'wlan.fc.type_subtype==12'
count "EAPOL (handshake)"  'eapol'
note "Networks with the same name but different addresses (possible evil twin):"
tshark -r "$F" -Y 'wlan.fc.type_subtype==8 && wlan.ssid' -T fields -e wlan.ssid -e wlan.bssid 2>/dev/null | sort -u |
  awk -F'\t' '{n[$1]++; m[$1]=m[$1]" "$2} END{for(i in n) if(n[i]>1) print "  " i ":" m[i]}' |
  python3 -c "
import re,sys
for l in sys.stdin:
    name,rest=l.strip().split(':',1)
    try: name=bytes.fromhex(name).decode()
    except ValueError: pass
    print('  '+name+':'+rest)"
