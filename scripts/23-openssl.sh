#!/usr/bin/env bash
# Hash, encrypt, sign and verify a message
# Tool: openssl | Chapter: 23
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 23-openssl.sh             run the exercise
#   bash 23-openssl.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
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

banner 23 "Hash, encrypt, sign and verify a message"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: openssl. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install openssl; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" || die "Cannot write to $OUT"

# ---------- exercise ----------
need openssl
cd "$OUT" || exit 1
echo "Hello Zarqa" > msg.txt
show sha256sum msg.txt
note "Encryption (training password: lab-only)"
show openssl enc -aes-256-cbc -pbkdf2 -salt -in msg.txt -out msg.enc -pass pass:lab-only
show openssl enc -d -aes-256-cbc -pbkdf2 -in msg.enc -pass pass:lab-only
note "Digital signature"
( umask 077; openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 -out private.pem 2>/dev/null )
show openssl pkey -in private.pem -pubout -out public.pem
show openssl dgst -sha256 -sign private.pem -out msg.sig msg.txt
show openssl dgst -sha256 -verify public.pem -signature msg.sig msg.txt
echo "changed" >> msg.txt; note "After changing the message (failure is expected):"
show openssl dgst -sha256 -verify public.pem -signature msg.sig msg.txt || true
