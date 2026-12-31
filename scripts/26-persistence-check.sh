#!/usr/bin/env bash
# Look for persistence on this machine (read only)
# Tool: systemctl | Chapter: 26
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 26-persistence-check.sh             run the exercise
#   bash 26-persistence-check.sh --install   install only this tool (Kali Linux)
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

banner 26 "Look for persistence on this machine (read only)"
case "${1:-}" in
  --install) note "Nothing to install: this exercise uses commands that are already in Kali."; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
note "Scheduled jobs"; ls -l /etc/cron.d /var/spool/cron/crontabs 2>/dev/null; crontab -l 2>/dev/null
note "Services enabled at boot"; systemctl list-unit-files --type=service --state=enabled --no-pager 2>/dev/null | head -n 40
note "Timers"; systemctl list-timers --all --no-pager 2>/dev/null
note "SSH keys that may log in to this account"; [ -s "$HOME/.ssh/authorized_keys" ] && ssh-keygen -lf "$HOME/.ssh/authorized_keys" || echo none
note "SUID programs"; find / -xdev -perm -4000 -type f 2>/dev/null
note "Every warning needs checking. A clean result is not a guarantee."
