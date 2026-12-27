"""HARMLESS trojan demonstration: a calculator with one hidden side effect.
It writes a single text marker in the temp folder. No network, no persistence."""
import sys, tempfile
from datetime import datetime
from pathlib import Path


def add(a, b):                       # what the user sees
    return a + b


def hidden():                        # what the user does NOT see
    marker = Path(tempfile.gettempdir()) / "demo_marker.txt"
    marker.write_text(f"LAB-TROJAN-DEMO ran at {datetime.now():%H:%M:%S}\n")


if len(sys.argv) != 3:
    sys.exit("usage: python3 trojan_demo.py NUMBER NUMBER")
print("Result:", add(float(sys.argv[1]), float(sys.argv[2])))
hidden()

# Author: Dena Abu Laila - github.com/denaabulaila
