#!/usr/bin/env bash
# Start Tor and compare the visible address
# Tool: tor | Chapter: 28
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 28-tor.sh             run the exercise
#   bash 28-tor.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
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
confirm() {
  local a=; printf '%s' "${Y}[?] $* Type yes: $N" >&2; read -r a || true
  [ "$a" = yes ] || die "Cancelled."
}

banner 28 "Start Tor and compare the visible address"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: tor curl. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install tor curl; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need tor; need curl
note "Follow your country's law and your institution's rules."
WAS=$(systemctl is-active tor@default 2>/dev/null || true)
[ "$WAS" = active ] || { confirm "Start the tor service on this machine?"; show as_root systemctl start tor; }
for _ in $(seq 30); do curl -s -m 10 --socks5-hostname 127.0.0.1:9050 https://check.torproject.org/api/ip && ok=1 && break; sleep 2; done
echo; [ -n "${ok:-}" ] || note "Tor is not connected yet. Check: journalctl -u tor@default -n 20"
note "Stop it with: sudo systemctl stop tor"
