#!/usr/bin/env bash
# Match the training sample with a YARA rule
# Tool: yara | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 27-yara.sh             run the exercise
#   bash 27-yara.sh --install   install only this tool (Kali Linux)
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

banner 27 "Match the training sample with a YARA rule"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: yara. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install yara; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
cat > "$LABS/lab.yar" <<'EOF_LAB'
// Author: Dena Abu Laila - github.com/denaabulaila
rule Lab_Sample_Gate
{
    meta:
        author      = "student"
        description = "Training sample from the book"
    strings:
        $url = "/gate.php" ascii
        $run = "CurrentVersion\\Run" ascii
        $cmd = "cmd.exe /c" ascii
    condition:
        uint16(0) == 0x5A4D and filesize < 1MB and 2 of them
}
EOF_LAB
base64 -d <<'EOF_LAB' | gunzip > "$LABS/sample.bin"
H4sIAAAAAAAC/93HSw6CMBAA0DnKnKAgxoXujJqY+IHgL5puahmlCXTIMASPr+fw7d7hAXCuQ4+d
8Ftci97FyIpPQhkihojr/IQtVwSw25THzX6amappAK5BdHBNIazkFaBW7RZJMplnJjWZmaXJ2ymZ
ru4AfFsZ+hAmHseaXRsAtrvVxZ74paMTsofghfvf7C3EisfergYRinol6QNHWw4RoFje9/lyvYA/
8QXjVZ2UfQEAAA==
EOF_LAB

# ---------- exercise ----------
need yara
show yara -s "$LABS/lab.yar" "${1:-$LABS/sample.bin}"
note "False-positive test on system programs (no output is good):"
show yara -r "$LABS/lab.yar" /usr/bin
