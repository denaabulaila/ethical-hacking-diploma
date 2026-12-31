#!/usr/bin/env bash
# Build the training program and open Ghidra
# Tool: ghidra | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 27-ghidra.sh             run the exercise
#   bash 27-ghidra.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
LABS="$OUT/files"       # training files of this exercise are written here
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
build_check() {
  if command -v gcc >/dev/null; then BIN="$OUT/check"; show gcc -O0 -o "$BIN" "$LABS/check.c"
  elif command -v x86_64-w64-mingw32-gcc >/dev/null; then BIN="$OUT/check.exe"; show x86_64-w64-mingw32-gcc -O0 -o "$BIN" "$LABS/check.c"
  else need gcc; fi || die "Build failed."
}

banner 27 "Build the training program and open Ghidra"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: ghidra gcc. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install ghidra gcc; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
cat > "$LABS/check.c" <<'EOF_LAB'
// Author: Dena Abu Laila - github.com/denaabulaila
/* check.c - harmless training program for the Ghidra exercise.
   Build: x86_64-w64-mingw32-gcc -O0 -o check.exe check.c        */
#include <stdio.h>
#include <string.h>

int check_code(const char *input)
{
    char secret[8];
    const char encoded[] = "M@C3137";      /* every byte XOR 1 */
    int i;

    for (i = 0; i < 7; i++)
        secret[i] = encoded[i] ^ 1;
    secret[7] = '\0';
    return strcmp(input, secret) == 0;
}

int main(void)
{
    char input[32];

    printf("Enter the lab code: ");
    if (scanf("%31s", input) != 1)
        return 1;
    if (check_code(input))
        puts("Correct! Now explain how you found it.");
    else
        puts("Wrong code.");
    return 0;
}
EOF_LAB

# ---------- exercise ----------
need ghidra
build_check
note "In Ghidra: File > New Project, then import $BIN"
note "Find check_code and recover the secret without reading check.c."
show ghidra
