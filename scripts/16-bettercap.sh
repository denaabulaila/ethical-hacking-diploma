#!/usr/bin/env bash
# Discover hosts on the isolated lab network
# Tool: bettercap | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 16-bettercap.sh             run the exercise
#   bash 16-bettercap.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
ME="bash ${0/#$PWD\//}"
LAB_NET="${LAB_NET:-192.168.56.0/24}"      # your isolated host-only network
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
lab_only() {
  python3 - "$1" "$LAB_NET" <<'PY' || die "Target refused: $1. Allowed: 127.0.0.0/8 and $LAB_NET. For another private lab network: LAB_NET=10.0.5.0/24 $ME"
import ipaddress, sys
try:
    target, lab = (ipaddress.ip_network(x, strict=False) for x in sys.argv[1:3])
    local = ipaddress.ip_network("127.0.0.0/8")
    private = [ipaddress.ip_network(n) for n in ("10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16")]
    ok = target.subnet_of(local) or (target.subnet_of(lab) and any(lab.subnet_of(p) for p in private))
except (ValueError, TypeError):
    ok = False
sys.exit(not ok)
PY
}

banner 16 "Discover hosts on the isolated lab network"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: bettercap. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install bettercap; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need bettercap
IF="${1:-}"
[ -n "$IF" ] || { note "Usage: $ME eth1   (the host-only interface)"; ip -br addr; exit 0; }
ADDR=$(ip -4 -o addr show dev "$IF" 2>/dev/null | awk '{print $4; exit}')
[ -n "$ADDR" ] || die "Interface $IF has no IPv4 address"
lab_only "$ADDR"
show as_root bettercap -iface "$IF" -eval "net.recon on; net.probe on; sleep 10; net.show; quit"
