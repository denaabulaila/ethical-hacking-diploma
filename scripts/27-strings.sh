#!/usr/bin/env bash
# First static look at a harmless sample
# Tool: strings | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 27-strings.sh             run the exercise
#   bash 27-strings.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
LABS="$OUT/files"       # training files of this exercise are written here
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

banner 27 "First static look at a harmless sample"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: binutils. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install binutils; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
base64 -d <<'EOF_LAB' | gunzip > "$LABS/sample.bin"
H4sIAAAAAAAC/93HSw6CMBAA0DnKnKAgxoXujJqY+IHgL5puahmlCXTIMASPr+fw7d7hAXCuQ4+d
8Ftci97FyIpPQhkihojr/IQtVwSw25THzX6amappAK5BdHBNIazkFaBW7RZJMplnJjWZmaXJ2ymZ
ru4AfFsZ+hAmHseaXRsAtrvVxZ74paMTsofghfvf7C3EisfergYRinol6QNHWw4RoFje9/lyvYA/
8QXjVZ2UfQEAAA==
EOF_LAB
cat > "$LABS/triage.py" <<'EOF_LAB'
# Author: Dena Abu Laila - github.com/denaabulaila
import hashlib, math, re, sys
from collections import Counter

RULES = {
    "url": rb"https?://[\w./:-]+",
    "ip": rb"\b(?:\d{1,3}\.){3}\d{1,3}\b",
    "registry": rb"HK(?:CU|LM|EY_\w+)\\[\w\\ ]+",
    "api": rb"VirtualProtect|VirtualAlloc|CreateRemoteThread|WriteProcessMemory",
    "command": rb"powershell[^\x00]{0,40}|cmd\.exe[^\x00]{0,30}",
}

def entropy(data):
    return -sum(c / len(data) * math.log2(c / len(data)) for c in Counter(data).values())

data = open(sys.argv[1], "rb").read()
print("size   :", len(data), "bytes")
print("magic  :", data[:2], "(PE)" if data[:2] == b"MZ" else "")
print("md5    :", hashlib.md5(data).hexdigest())
print("sha256 :", hashlib.sha256(data).hexdigest())
print(f"entropy: {entropy(data):.2f} / 8")
for name, pattern in RULES.items():
    for hit in sorted(set(re.findall(pattern, data))):
        print(f"{name:<9}: {hit.decode(errors='replace')}")
EOF_LAB

# ---------- exercise ----------
need strings binutils
F="${1:-$LABS/sample.bin}"; [ -f "$F" ] || die "File not found: $F"
show sha256sum "$F"
show strings -n 6 "$F"
note "Summary by the book's triage.py:"
show python3 "$LABS/triage.py" "$F"
