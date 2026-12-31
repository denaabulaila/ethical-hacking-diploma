#!/usr/bin/env bash
# Read the DNS records of a domain (passive)
# Tool: dig | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 12-dig.sh             run the exercise
#   bash 12-dig.sh --install   install only this tool (Kali Linux)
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
valid_domain() { [[ "$1" =~ ^[A-Za-z0-9]([A-Za-z0-9.-]*[A-Za-z0-9])?$ ]] || die "Bad domain: $1"; }

banner 12 "Read the DNS records of a domain (passive)"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: bind9-dnsutils. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install bind9-dnsutils; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need dig bind9-dnsutils
D="${1:-example.com}"; valid_domain "$D"; O=(+short +time=3 +tries=2)
if [ -n "${2:-}" ]; then valid_domain "$2"; O+=("@$2"); fi
note "Domain: $D   (change it: $ME your-domain.tld)"
for type in A AAAA MX NS TXT; do show dig "${O[@]}" "$D" "$type"; done
note "SPF is in the TXT answer. DMARC is here:"
show dig "${O[@]}" "_dmarc.$D" TXT
note "Timed out? Ask another DNS server: $ME $D 1.1.1.1"
