# Author: Dena Abu Laila - github.com/denaabulaila
import ipaddress, sys

for text in sys.argv[1:] or ["192.168.56.102/24", "192.168.10.77/26", "10.0.12.1/30"]:
    net = ipaddress.ip_interface(text).network
    hosts = net.num_addresses - 2
    print(f"{text:<20} network={net.network_address} mask={net.netmask}")
    print(f"{'':<20} hosts={net[1]} - {net[-2]} ({hosts}) broadcast={net.broadcast_address}")