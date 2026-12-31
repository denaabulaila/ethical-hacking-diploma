#!/usr/bin/env bash
# Generate a small pattern word list
# Tool: crunch | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 22-crunch.sh             run the exercise
#   bash 22-crunch.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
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

banner 22 "Generate a small pattern word list"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: crunch. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install crunch; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" || die "Cannot write to $OUT"

# ---------- exercise ----------
need crunch
L="${1:-7}"; PAT="${2:-Lab%%%%}"
[[ "$L" =~ ^[0-9]+$ ]] || die "Usage: $ME LENGTH PATTERN"
show crunch "$L" "$L" -t "$PAT" -o "$OUT/crunch.txt"
wc -l "$OUT/crunch.txt"; note "% = digit, @ = lower-case letter, , = upper-case letter"
