# Author: Dena Abu Laila - github.com/denaabulaila
import socket

HOST = "127.0.0.1"          # your own machine only
PORTS = [22, 80, 443, 5000, 8000]

for port in PORTS:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        s.settimeout(0.5)
        state = "OPEN" if s.connect_ex((HOST, port)) == 0 else "closed"
        print(f"TCP {port:<5} {state}")