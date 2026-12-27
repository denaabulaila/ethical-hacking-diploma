# Author: Dena Abu Laila - github.com/denaabulaila
"""Creates a harmless file that only CONTAINS suspicious-looking strings."""
parts = [b"MZ", b"This program cannot be run in DOS mode", b"KERNEL32.dll",
         b"VirtualProtect", b"http://192.0.2.50/gate.php", b"cmd.exe /c whoami",
         b"HKCU\\Software\\Microsoft\\Windows\\CurrentVersion\\Run", b"PAYLOAD:"]
open("sample.bin", "wb").write(b"\x00\x00".join(parts) + b"\x00" * 200)
print("sample.bin created")