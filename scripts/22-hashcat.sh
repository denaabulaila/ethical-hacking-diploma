#!/usr/bin/env bash
# The same hashes with Hashcat: dictionary, then mask
# Tool: hashcat | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 22-hashcat.sh             run the exercise
#   bash 22-hashcat.sh --install   install only this tool (Kali Linux)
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

banner 22 "The same hashes with Hashcat: dictionary, then mask"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: hashcat. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install hashcat; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
cat > "$LABS/hash_lab.py" <<'EOF_LAB'
# Author: Dena Abu Laila - github.com/denaabulaila
import hashlib, os, time

WORDS = ["123456", "qwerty", "letmein", "abc123", "password", "zarqa2026"]

def md5(text):
    return hashlib.md5(text.encode()).hexdigest()

def slow(text, salt):
    return hashlib.pbkdf2_hmac("sha256", text.encode(), salt, 600_000)

target = md5("password")
print("target:", target)
for tries, word in enumerate(WORDS, 1):
    if md5(word) == target:
        print(f"cracked after {tries} tries: {word}")
        break

print("same password, two salts:")
for _ in range(2):
    salt = os.urandom(8)
    print(" ", salt.hex(), slow("password", salt).hex()[:32], "...")

t = time.perf_counter()
for _ in range(100_000):
    hashlib.md5(b"x").digest()
fast_rate = 100_000 / (time.perf_counter() - t)
t = time.perf_counter()
slow("x", b"saltsalt")
slow_rate = 1 / (time.perf_counter() - t)
print(f"MD5: {fast_rate:,.0f} guesses/s   PBKDF2: {slow_rate:,.1f} guesses/s")
EOF_LAB
cat > "$LABS/small.txt" <<'EOF_LAB'
123456
qwerty
letmein
falcon
petra2025
abc123
password
zarqa2026
student
welcome
EOF_LAB

# ---------- exercise ----------
need hashcat
H="$OUT/hashes-hc.txt"; for p in abc123 falcon; do printf '%s' "$p" | md5sum | cut -d' ' -f1; done > "$H"
show hashcat -m 0 -a 0 --potfile-disable --quiet "$H" "$LABS/small.txt"
note "Mask: three letters + three digits"
show hashcat -m 0 -a 3 --potfile-disable --quiet "$H" '?l?l?l?d?d?d'
note "Now compare speeds with a slow hash: python3 $LABS/hash_lab.py"
