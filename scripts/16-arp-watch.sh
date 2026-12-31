#!/usr/bin/env bash
# Detect ARP spoofing (defence)
# Tool: tshark | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 16-arp-watch.sh             run the exercise
#   bash 16-arp-watch.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
LABS="$OUT/files"       # training files of this exercise are written here
if [ -t 1 ]; then B=$'\e[1;36m'; Y=$'\e[33m'; R=$'\e[31m'; N=$'\e[0m'; else B=; Y=; R=; N=; fi

banner() {
  printf '%s\n' "$B============================================================" \
    "  Ethical Hacking Diploma  |  Author: Dena Abu Laila" \
    "  Chapter $1: $2" \
    "============================================================$N"
}
note() { printf '%s\n' "${Y}[*] $*$N" >&2; }
die()  { printf '%s\n' "${R}[!] $*$N" >&2; exit 1; }
show() {    # print a command the student can copy, then run it
  local a line=
  for a in "$@"; do
    case "$a" in as_root) a=sudo ;; ''|*[!A-Za-z0-9_./:=,@%+-]*) a="'$a'" ;; esac
    line+=" $a"
  done
  printf '\n%s$%s%s\n' "$B" "$line" "$N" >&2; "$@"
}
as_root() { if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi; }

banner 16 "Detect ARP spoofing (defence)"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: tshark. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install tshark; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
base64 -d <<'EOF_LAB' | gunzip > "$LABS/arp_spoof.pcap"
H4sIAAAAAAAC/7tyeNNCJgYWBhj4/5+BgRFICzAsyQTxtaD4PxhwMKifYWDmYGNg5GBgYwGRIP6B
FRbpEN1AFqMgmk6IGi4GdRAbppMJwgepR5ghhFUnkFwF1AXXCeGj6hRG0wm1DZfOdITtImTbKUq2
nWJk2ylOtp0SZNspSbadUmTbKU22nQDyxIeP0AIAAA==
EOF_LAB

# ---------- exercise ----------
note "1) Training capture: one IP claimed by two MAC addresses?"
if command -v tshark >/dev/null; then
  tshark -r "${1:-$LABS/arp_spoof.pcap}" -Y 'arp.opcode==2' -T fields -e arp.src.proto_ipv4 -e arp.src.hw_mac 2>/dev/null | sort -u |
    awk '{n[$1]++; m[$1]=m[$1]" "$2} END{for(i in n) print (n[i]>1?"ALERT ":"ok    ") i ":" m[i]}' | sort
else note "   needs tshark: sudo apt install tshark"; fi
note "2) This machine: one MAC used by several IPv4 neighbours?"
ip -4 neigh | awk '/lladdr/{for(i=1;i<NF;i++)if($i=="lladdr")k=$(i+1); n[k]++; m[k]=m[k]" "$1} END{for(i in n)if(n[i]>1){print "CHECK " i ":" m[i];f=1} if(!f)print "nothing suspicious"}'
note "Continuous monitoring: sudo apt install arpwatch ; sudo arpwatch -i eth1"
