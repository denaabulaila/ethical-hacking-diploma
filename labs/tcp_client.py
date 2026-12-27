# Author: Dena Abu Laila - github.com/denaabulaila
import socket, sys

message = sys.argv[1] if len(sys.argv) > 1 else "hello lab"
try:
    with socket.create_connection(("127.0.0.1", 5000), timeout=5) as c:
        c.sendall(message.encode())
        print(c.recv(1024).decode())
except ConnectionRefusedError:
    print("Server is down")