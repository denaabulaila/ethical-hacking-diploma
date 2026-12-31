#!/usr/bin/env bash
# Start BeEF for the browser exercise
# Tool: beef-xss | Chapter: 21
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 21-beef.sh             run the exercise
#   bash 21-beef.sh --install   install only this tool (Kali Linux)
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

banner 21 "Start BeEF for the browser exercise"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: beef-xss. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install beef-xss; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need beef-xss
note "Use your own browser only, and the demo page on this machine:"
note "  http://127.0.0.1:3000/demos/basic.html      panel: http://127.0.0.1:3000/ui/panel"
note "Stop with: sudo beef-xss-stop      Defence: test a Content-Security-Policy header."
confirm "Is this an isolated lab machine?"
show as_root beef-xss-start
