#!/usr/bin/env bash
# Block repeated SSH guesses (defence)
# Tool: fail2ban | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 22-fail2ban.sh             run the exercise
#   bash 22-fail2ban.sh --install   install only this tool (Kali Linux)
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

banner 22 "Block repeated SSH guesses (defence)"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: fail2ban. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install fail2ban; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need fail2ban-client fail2ban
J=/etc/fail2ban/jail.d/lab-sshd.local
note "Usage: $ME [--apply | --remove]   (without an option nothing is changed)"
case "${1:-}" in
  --apply) confirm "Write $J and restart fail2ban on THIS machine?"
    printf '[sshd]\nenabled = true\nbackend = systemd\nmaxretry = 5\nfindtime = 10m\nbantime = 15m\n' | as_root tee "$J"
    show as_root systemctl restart fail2ban; sleep 2 ;;
  --remove) show as_root rm -f "$J"; show as_root systemctl restart fail2ban; sleep 2 ;;
esac
if systemctl is-active -q fail2ban; then show as_root fail2ban-client status
else note "fail2ban is not running. Start it with: $ME --apply"; fi
