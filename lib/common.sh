# shellcheck shell=bash
# Shared helpers
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
set -uo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
ME="bash scripts/$(basename "$0")"
LABS="$ROOT/labs"; OUT="$ROOT/results"; mkdir -p "$OUT"
LAB_NET="${LAB_NET:-192.168.56.0/24}"      # your isolated host-only network
SITE=http://127.0.0.1:8080                 # labs/lab_site.py
APP=http://127.0.0.1:8000                  # labs/vuln_app.py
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

confirm() {
  local a=; printf '%s' "${Y}[?] $* Type yes: $N" >&2; read -r a || true
  [ "$a" = yes ] || die "Cancelled."
}

valid_domain() { [[ "$1" =~ ^[A-Za-z0-9]([A-Za-z0-9.-]*[A-Za-z0-9])?$ ]] || die "Bad domain: $1"; }

# Allows this machine and the private lab network only.
lab_only() {
  python3 - "$1" "$LAB_NET" <<'PY' || die "Target refused: $1. Allowed: 127.0.0.0/8 and $LAB_NET. For another private lab network: LAB_NET=10.0.5.0/24 $ME"
import ipaddress, sys
try:
    target, lab = (ipaddress.ip_network(x, strict=False) for x in sys.argv[1:3])
    local = ipaddress.ip_network("127.0.0.0/8")
    private = [ipaddress.ip_network(n) for n in ("10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16")]
    ok = target.subnet_of(local) or (target.subnet_of(lab) and any(lab.subnet_of(p) for p in private))
except (ValueError, TypeError):
    ok = False
sys.exit(not ok)
PY
}

# Builds the harmless Ghidra/radare2 exercise. Sets BIN.
build_check() {
  if command -v gcc >/dev/null; then BIN="$OUT/check"; show gcc -O0 -o "$BIN" "$LABS/check.c"
  elif command -v x86_64-w64-mingw32-gcc >/dev/null; then BIN="$OUT/check.exe"; show x86_64-w64-mingw32-gcc -O0 -o "$BIN" "$LABS/check.c"
  else need gcc; fi || die "Build failed."
}

PIDS=()
cleanup() { [ ${#PIDS[@]} -eq 0 ] || kill "${PIDS[@]}" 2>/dev/null; }
trap cleanup EXIT

serve() {   # file, url, text that proves it is our page
  if curl -s -m 3 "$2" | grep -q "$3"; then note "Training server already running: $2"; return; fi
  if curl -s -m 3 -o /dev/null "$2"; then die "Another program is using $2. Stop it first."; fi
  python3 "$LABS/$1" >/dev/null 2>&1 & PIDS+=($!)
  for _ in $(seq 25); do curl -s -m 2 "$2" | grep -q "$3" && { note "Training server started: $2"; return; }; sleep 0.2; done
  die "Could not start $1"
}
start_site() { need curl; serve lab_site.py "$SITE/" "Zarqa Training Portal"; }
start_app()  { need curl; serve vuln_app.py "$APP/hello?q=ready" "Hello ready"; }

# Accepts http(s) addresses of this machine or the lab network. Starts the training site when it is the target.
lab_url() {
  [[ "$1" =~ ^https?://([0-9.]+)(:[0-9]+)?(/[A-Za-z0-9._/-]*)?$ ]] || die "Use an address like http://192.168.56.102/path"
  lab_only "${BASH_REMATCH[1]}"
  case "$1" in "$SITE"|"$SITE"/*) start_site ;; esac
}
