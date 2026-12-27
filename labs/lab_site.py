# Author: Dena Abu Laila - github.com/denaabulaila
"""Small training web site for whatweb, nikto, gobuster, cewl and hydra. Runs on 127.0.0.1 only."""
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs

USERS = {"student": "zarqa2026"}          # weak on purpose, exists only in this lab

HOME = """<!DOCTYPE html><html><head><title>Lab Portal</title>
<meta name="generator" content="LabCMS 1.0"></head><body><h1>Zarqa Training Portal</h1>
<p>Welcome to the networking laboratory. Students practice scanning, passwords and defence.</p>
<a href="/about">About</a> <a href="/login">Login</a></body></html>"""
ABOUT = """<!DOCTYPE html><html><head><title>About</title></head><body><h1>About the laboratory</h1>
<p>Courses: cybersecurity, forensics, cryptography. Mascot: falcon. Building: Petra.</p></body></html>"""
FORM = """<!DOCTYPE html><html><head><title>Login</title></head><body><h1>Login</h1>{msg}
<form method="post" action="/login"><input name="username"><input name="password" type="password">
<button>Login</button></form></body></html>"""
PAGES = {
    "/": HOME, "/index.html": HOME, "/about": ABOUT, "/login": FORM.format(msg=""),
    "/robots.txt": "User-agent: *\nDisallow: /backup/\nDisallow: /admin\n",
    "/backup/": "<html><head><title>Index of /backup</title></head><body><h1>Index of /backup</h1>"
                "<a href='notes.txt'>notes.txt</a></body></html>",
    "/backup/notes.txt": "TODO: remove this folder before going live\n",
}

class Site(BaseHTTPRequestHandler):
    def reply(self, code, text, extra=()):
        body = text.encode()
        self.send_response(code)
        kind = "text/plain" if self.path.endswith(".txt") else "text/html"
        self.send_header("Content-Type", kind + "; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        for name, value in extra:
            self.send_header(name, value)
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def do_GET(self):
        path = self.path.split("?")[0]
        if path == "/admin":
            self.reply(403, "<h1>403 Forbidden</h1>")
        elif path == "/backup":
            self.reply(301, "", [("Location", "/backup/")])
        elif path in PAGES:
            self.reply(200, PAGES[path], [("Set-Cookie", "session=lab123")] if path == "/login" else [])
        else:
            self.reply(404, "<h1>404 Not Found</h1>")

    do_HEAD = do_GET

    def do_POST(self):
        size = min(int(self.headers.get("Content-Length", 0)), 4096)
        data = parse_qs(self.rfile.read(size).decode(errors="replace"))
        user, password = data.get("username", [""])[0], data.get("password", [""])[0]
        if self.path == "/login" and USERS.get(user) == password and user:
            self.reply(200, "<h1>Welcome " + user.title() + "</h1>")
        else:
            self.reply(200, FORM.format(msg="<p>Login failed</p>"))

    def log_message(self, *args):
        pass

if __name__ == "__main__":
    print("Open http://127.0.0.1:8080/")
    ThreadingHTTPServer(("127.0.0.1", 8080), Site).serve_forever()