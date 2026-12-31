#!/usr/bin/env bash
# What is already known about one public address
# Tool: shodan | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 12-shodan.sh             run the exercise
#   bash 12-shodan.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
ME="bash ${0/#$PWD\//}"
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
confirm() {
  local a=; printf '%s' "${Y}[?] $* Type yes: $N" >&2; read -r a || true
  [ "$a" = yes ] || die "Cancelled."
}

banner 12 "What is already known about one public address"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: python3-shodan. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install python3-shodan; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need shodan python3-shodan
if ! shodan info >/dev/null 2>&1; then
  note "No API key yet. Create a free account at shodan.io, then run yourself:"
  note "  shodan init YOUR_KEY     (never share or upload the key)"
  exit 0
fi
show shodan info
if [ -n "${1:-}" ]; then
  confirm "Is $1 yours, or do you have written permission to study it?"
  show shodan host "$1"
else note "Next: $ME PUBLIC_IP"; fi
