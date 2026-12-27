# Author: Dena Abu Laila - github.com/denaabulaila
import socket
from datetime import datetime

HOST, PORT = "127.0.0.1", 5000

with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as server:
    server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    server.bind((HOST, PORT))
    server.listen()
    server.settimeout(20)
    print(f"[TCP] listening on {HOST}:{PORT}", flush=True)
    try:
        while True:
            conn, addr = server.accept()
            with conn:
                conn.settimeout(5)
                try:
                    text = conn.recv(1024).decode(errors="replace")
                except TimeoutError:
                    continue
                stamp = datetime.now().strftime("%H:%M:%S")
                print(f"{stamp} {addr[0]}:{addr[1]} -> {text!r}", flush=True)
                if text:
                    conn.sendall(("ACK: " + text.upper()).encode())
    except TimeoutError:
        print("[TCP] idle, stopping")