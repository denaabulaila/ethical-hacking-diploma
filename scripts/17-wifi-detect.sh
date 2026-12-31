#!/usr/bin/env bash
# Detect Wi-Fi attacks in the training capture (defence)
# Tool: tshark | Chapter: 17
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 17-wifi-detect.sh             run the exercise
#   bash 17-wifi-detect.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
LABS="$OUT/files"       # training files of this exercise are written here
export PYTHONDONTWRITEBYTECODE=1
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
need() { command -v "$1" >/dev/null 2>&1 || die "$1 is not installed. Run: sudo apt install ${2:-$1}"; }

banner 17 "Detect Wi-Fi attacks in the training capture (defence)"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: tshark. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install tshark; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
base64 -d <<'EOF_LAB' | gunzip > "$LABS/wifi_attacks.pcap"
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
z5jgRCpbe8SN38T7hVYNntdUrDee/t7774PY/lavF/1HDzlRKdvR+nuXfNp4fxLb32rv/8mh652o
lkVvdeE3NPD+JLa/dcO7uVNHOZGVff+8G7+Z9yex/a3KP9958B4namVFR134jYz3C7H9poUjfv/5
+U70l7Gzwy78Rt4vxPabVs75nXrQiYGygdPc+C28X2jPgvtzaioFw97vV7H9rTlfvJo0xIl62ZiX
XPJpquP9SWx/K7I+acKJTjTKDHrahd/E+5PY/taR+/tsnunEYNnSvm78Vt6fxPa3nl96ozLNiaGy
jdNd+M31vD+J7Tdl/afiI8WJ4bLIdjd+M+8XYvtNO5/W58x3olm2P2lD1/wWxvuFdh74PApLJXWD
9/tVbH9rwUm+GVucGClLHuCWTwPvT2L7WymTz/k034nRMnWOG7+F9yex/a0VvV/Iu9qJsbIzXnPh
t9bx/iS2v7VkxoSkF51I5cPSn3HhN/L+JLa/9T6bfd92Jyrl+kA3fivvF2L7TddfvKTbMCeq5fPm
u/Db6nm/0N4D98+s51XDz3i/X8X2t75c1nbJ6U5k5avecMunifcnsf2t8rFjb37RiVq5mf0HF34b
709i+1sLjlL3vU70l384uGt+E2vg/Ulsf+uLSxrW/ODEQPnh+9z4Lbw/ie1v7fS9/eVoJ+rlytsu
/DrG+4XYflPumVlzH3eiUd4jf6MLv5H3C20suH/mTyVto/f7VWx/a9Svx+w424nB8v5D3fJp5f1J
bH9r7nVjZ/Z3Yqg88KALv76O9yex/a3NA5f17OXEcPnUPW78Jt6fxPa3jiyJvLfWiWb5wuJNLvw2
3p/E9rfG3nnbQ/OdGCkPD3fhN9TzfiG23/TqQ8Ou+pMTo+WvP+TGb+6i3joC7p9Z9VJkk/f7VWx/
68nJd6dd5cRY+WcfuOTTeMx55262v/YHn9fUrXrzOW/5/Ki3B1wfN1IptllCbwy4vhlMJfut6571
DoPrU6FUUl6U0JsF1v/hVAptldArAs+rmanETAm9VeD82/pGF/NlCb0m8HnNqLWesF1Cbwc4/sVS
KfqKN70T7Xo1H9xPpTTSX5XQawf9RUkjek1Crx58HkhNo+BOCb1toL+wNFJ3SegNAc/ja2kUfkNC
rwP0F38aaW9K6E0G/SWQRpG3JPR8YL2kW+tXb0voLQD9xUij2DsSet3B+UowjYzd3vROsvcbdNBf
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
4XwKvS2hNwF0LjOf7DUFL3r/DyM7JxEFDAEA
EOF_LAB

# ---------- exercise ----------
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
