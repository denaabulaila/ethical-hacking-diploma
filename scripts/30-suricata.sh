#!/usr/bin/env bash
# Detect a port scan in a training capture (defence)
# Tool: suricata | Chapter: 30
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 30-suricata.sh             run the exercise
#   bash 30-suricata.sh --install   install only this tool (Kali Linux)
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
need() { command -v "$1" >/dev/null 2>&1 || die "$1 is not installed. Run: sudo apt install ${2:-$1}"; }

banner 30 "Detect a port scan in a training capture (defence)"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: suricata. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install suricata; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
cat > "$LABS/local.rules" <<'EOF_LAB'
# Author: Dena Abu Laila - github.com/denaabulaila
alert icmp any any -> $HOME_NET any (msg:"LAB ICMP echo request"; itype:8; sid:1000010; rev:1;)
alert tcp any any -> $HOME_NET any (msg:"LAB possible SYN scan"; flags:S; threshold:type both, track by_src, count 50, seconds 5; sid:1000011; rev:1;)
alert tcp any any -> $HOME_NET 22 (msg:"LAB SSH brute force"; flags:S; threshold:type both, track by_src, count 10, seconds 60; sid:1000012; rev:1;)
alert http any any -> $HOME_NET any (msg:"LAB SQLi UNION SELECT"; flow:to_server,established; http.uri; content:"union"; nocase; content:"select"; nocase; distance:0; sid:1000013; rev:1;)
alert http any any -> $HOME_NET any (msg:"LAB sqlmap user agent"; flow:to_server,established; http.user_agent; content:"sqlmap"; nocase; sid:1000014; rev:1;)
alert tcp $HOME_NET 21 -> any any (msg:"LAB vulnerable vsftpd 2.3.4 banner"; flow:to_client,established; content:"vsFTPd 2.3.4"; sid:1000015; rev:1;)
alert tcp any any -> $HOME_NET any (msg:"LAB possible SYN flood"; flags:S; threshold:type both, track by_dst, count 200, seconds 5; sid:1000016; rev:1;)
alert http any any -> $HOME_NET any (msg:"LAB Tomcat manager upload"; flow:to_server,established; http.uri; content:"/manager/html/upload"; sid:1000017; rev:1;)
EOF_LAB
base64 -d <<'EOF_LAB' | gunzip > "$LABS/syn_scan.pcap"
H4sIAAAAAAAC/52Wz0sUYRjHn/nhauEhrF1ZkNZAyIsdAkUJbC+B4MEBr4V1UOqitxAF8ygouBBh
lLEFCRV00U4uy0qB/gNCHoTSOrTjru66joKX9X3e95kn6vbMwOyyh/nw/Xzny85sf1t9Z4ML4VGv
A1jq+wq8f4K/e+hsgps5sNXnJ7Ca4B5AJ1hpSMcG1jY+9I6qc2yrF+IAzh+8yrPPK2dZQ/l56x+K
vt6w/qOMIQniigNX5xSp6LWcV37HDKXwIEKWos7iqizLhvJ2QUhJMAWN3hjKbE5klGAjXxu5hjLi
R8jis9ErQ0knLRmllSlo9NpQ2gcsiVErGx1oI9tQ6k8jZDlgo5e0lxUhJckU+y+lsC0ySrJRCY1+
1Q0l69jyLCU2ekF7uS2kdDMFjaZpL49siVE3G5W10b6h3M1EyFJmo0naS0FI8ZiCRiO0l7LIyGOj
Q220aSg/2hx5lkM2um8oG4NCyjhT0ChNe5lyJEbjaISHc+RdU5Qu2stHYZYJJHCWfkN5uCPKMsHt
VnS7K7SXRleepcLt3qG99Agp80xBoxv0PBp1JUbzbFTVRnO0l+cRslTZ6Drt5auQssgUNGqjvVRF
Rou8l2O9l0uG8qy9QZTFyiEhzBIc0V6GGgRZrBxnqWGWYJf2MiPMkkcCZykZSuqzKEue7/QJ3un9
YdrLboQsJ+GdDoq0l8sxEcXZY4oyqm3R86gvJjBy9rjdANutfaH3l8eyLM0+EsIsfp72siTJ0uxz
u6fY7vcO2stmhCynYbv+Or2/BDJKKsMUZbSToL10NAqMUhlu9wzbVX+UcAGi0cGoCAsAAA==
EOF_LAB

# ---------- exercise ----------
need suricata
D="$OUT/suricata"; mkdir -p "$D"; rm -f "$D"/*
R="$OUT/lab-count.rules"; sed '/possible SYN scan/s/count 50/count 10/' "$LABS/local.rules" > "$R"
[ -r /etc/suricata/suricata.yaml ] || die "Cannot read /etc/suricata/suricata.yaml (try with sudo)"
show suricata -r "$LABS/syn_scan.pcap" -S "$R" -k none -l "$D"
note "Alerts:"; cat "$D/fast.log"
note "The limit is 10 here and 50 in local.rules. Which one suits a real network, and why?"
