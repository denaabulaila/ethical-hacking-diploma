#!/usr/bin/env bash
# SQL injection on the local app, then the fixed version
# Tool: sqlmap | Chapter: 20
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file of the repository is needed.
#   bash 20-sqlmap.sh             run the exercise
#   bash 20-sqlmap.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
LABS="$OUT/files"       # training files of this exercise are written here
APP=http://127.0.0.1:8000                  # local vulnerable app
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
start_app()  { need curl; serve vuln_app.py "$APP/hello?q=ready" "Hello ready"; }

banner 20 "SQL injection on the local app, then the fixed version"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: sqlmap curl. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install sqlmap curl; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
cat > "$LABS/vuln_app.py" <<'EOF_LAB'
# Author: Dena Abu Laila - github.com/denaabulaila
"""Deliberately vulnerable training app. Runs on 127.0.0.1 only."""
import html, sqlite3
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs, urlparse

db = sqlite3.connect(":memory:")
db.executescript("""
CREATE TABLE users(id TEXT, name TEXT, role TEXT);
INSERT INTO users VALUES('1','sara','student'),('2','omar','student'),('3','admin','administrator');
""")

STYLE = """<style>body{font:20px Segoe UI;margin:36px;color:#1b2430}h1{font-size:28px;color:#14304f}
code{display:block;background:#1e2633;color:#e6edf3;padding:14px;border-radius:6px;margin:14px 0}
td,th{border:1px solid #c5ced8;padding:8px 22px;text-align:left}table{border-collapse:collapse}</style>"""

class App(BaseHTTPRequestHandler):
    def do_GET(self):
        url = urlparse(self.path)
        value = parse_qs(url.query).get("q", ["1"])[0]
        if url.path == "/user":                       # vulnerable
            sql = f"SELECT id,name,role FROM users WHERE id='{value}'"
            page = self.table("Vulnerable search", sql, sql, ())
        elif url.path == "/user-safe":                # fixed
            sql = "SELECT id,name,role FROM users WHERE id=?"
            page = self.table("Safe search", f"{sql}   params=({value!r},)", sql, (value,))
        elif url.path == "/hello":                    # vulnerable to reflected XSS
            page = f"<h1>Welcome</h1><p>Hello {value}</p>"
        else:                                         # fixed
            page = f"<h1>Welcome (safe)</h1><p>Hello {html.escape(value)}</p>"
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.end_headers()
        self.wfile.write((STYLE + page).encode())

    def table(self, title, shown, sql, args):
        try:
            rows = db.execute(sql, args).fetchall()
        except sqlite3.Error as error:
            return f"<h1>{title}</h1><code>{html.escape(shown)}</code><p>Database error: {error}</p>"
        body = "".join("<tr>" + "".join(f"<td>{html.escape(str(c))}</td>" for c in r) + "</tr>" for r in rows)
        return (f"<h1>{title}</h1><code>{html.escape(shown)}</code><table><tr><th>id</th><th>name</th>"
                f"<th>role</th></tr>{body}</table><p>{len(rows)} row(s)</p>")

if __name__ == "__main__":
    print("Open http://127.0.0.1:8000/user?q=1")
    HTTPServer(("127.0.0.1", 8000), App).serve_forever()
EOF_LAB

# ---------- exercise ----------
need sqlmap
start_app
O=(--batch --flush-session --disable-coloring -v 0 --output-dir="$OUT/sqlmap")
note "Vulnerable page:"
show sqlmap -u "$APP/user?q=1" -p q --dbms=sqlite -T users --dump "${O[@]}"
note "Fixed page (parameterised query), same tool:"
show sqlmap -u "$APP/user-safe?q=1" -p q --dbms=sqlite "${O[@]}"
