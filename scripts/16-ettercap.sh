#!/usr/bin/env bash
# Read a capture with Ettercap (offline)
# Tool: ettercap | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 16-ettercap.sh             run the exercise
#   bash 16-ettercap.sh --install   install only this tool (Kali Linux)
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

banner 16 "Read a capture with Ettercap (offline)"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: ettercap-graphical. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install ettercap-graphical; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
base64 -d <<'EOF_LAB' | gunzip > "$LABS/http_login.pcap"
H4sIAAAAAAAC/52SwUsbQRTG3yRBZDGghYIVkTmUWrCbGFNLCAgBqewh4EJDb6Vs3EncsplZdjdd
vSnorf9Ae6rQQq/1KpKARwuF0lsvnttLaKGHDZi+yay01Vx04O2yO29+73vfvK8nhwcpyMDFGgwA
CL4n4Z0jv9eS0GAen+Mw/wnS4/AYoASkApUpo9/9UGpikM/fYBnunmdmFohC4BrzhB9abtq16vIf
kdSzHMBTUKF4F2ykGgn1hyRKMiwj9+HJ7ZmF3R1JGEXtTqgd8gAyeKYhq3SeATwCFVjlCFL/aL8/
rDJmfEy0N04pmJhoS7qZinu/z5UDb1/9RxmeV6xLlMZQq4kcSO9hMjNvxb1fjqLsHN1AC0PSvjmJ
lBeK8vw7wCmouEI5TiizIynTcW8uxs7Wn9Ro3hVNh1OjVjPzhVwhqxkiCMtUWZpDS7PaquAh46Fe
2/ZYmVqe5zobVugInt/SoyjSG8Jv6W3fZXxD2Mz+e6DKeDPcLNNiKatltXbAfG612EoQtm3cvudZ
QRAJ316pWnV9nbvbemGpKFur3CHgoVpvlM31pLXoks37mBzL1r5M49wk7dDi4hJdE22OqqpCqS7T
/KZosasyF6VKWZ8a5PoXhIamO+ZU3Pv5Rl3Q4CW5/rB0MLk/pLxWlLP3N9DSR1JXDouk/AFpVugr
0wMAAA==
EOF_LAB

# ---------- exercise ----------
need ettercap ettercap-graphical
note "This script reads a file. It does not touch the network."
show ettercap -T -q -r "$LABS/http_login.pcap" </dev/null
note "Some versions print \"Aborted\" while closing. The result above is still complete."
note "The live exercise (chapter 16) is done by hand, only on your isolated host-only network."
