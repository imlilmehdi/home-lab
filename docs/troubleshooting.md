# Troubleshooting method

When someone says "the server is down", I check in order:

1. **Link** — interface up? `ip link`, `ethtool <iface>`
2. **Route** — `ip route get <target>`
3. **IP vs name** — ping the IP, then the hostname. IP works + name fails = DNS.
4. **DNS** — `dig <name>`, `dig @<resolver> <name>`
5. **Service** — `ss -tulnp`, `systemctl status <service>`, `journalctl -u <service> -n 100`
6. **Refused vs timeout** — refused = host reachable, service not listening / rejected. Timeout = filtering or path problem.
7. **Packets** — `tcpdump -ni <iface> host <target>` when the first checks disagree.
8. **MTU** — large packets fail, small pass: test with `ping -M do -s <size>`.

Document the root cause and the fix; a solved ticket without notes will be solved twice.
