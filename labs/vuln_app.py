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