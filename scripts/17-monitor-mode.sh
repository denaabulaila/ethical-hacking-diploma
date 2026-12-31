#!/usr/bin/env bash
# Switch YOUR adapter to monitor mode and back
# Tool: airmon-ng | Chapter: 17
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 17-monitor-mode.sh             run the exercise
#   bash 17-monitor-mode.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
ME="bash ${0/#$PWD\//}"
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

banner 17 "Switch YOUR adapter to monitor mode and back"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: aircrack-ng. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install aircrack-ng; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need airmon-ng aircrack-ng
case "${1:-}" in
  start) [ -n "${2:-}" ] || die "Usage: $ME start wlan0"
         confirm "This disconnects Wi-Fi on $2. Continue?"
         show as_root airmon-ng start "$2" ;;
  stop)  [ -n "${2:-}" ] || die "Usage: $ME stop wlan0mon"
         show as_root airmon-ng stop "$2"; note "If Wi-Fi does not return: sudo systemctl restart NetworkManager" ;;
  *)     show as_root airmon-ng; note "Usage: $ME start wlan0   |   $ME stop wlan0mon" ;;
esac
