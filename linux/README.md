# Linux notes

## Daily toolkit
```bash
systemctl status <service>
journalctl -u <service> -n 100 --no-pager
ss -tulnp
ip addr && ip route
dig <name>
df -h && free -h
```

## Checklists
- [ ] Updates applied, reboot need checked
- [ ] SSH key-only, password login reviewed
- [ ] Firewall rules reviewed (default deny inbound)
- [ ] Backups completed and one restore verified
- [ ] Logs reviewed for repeated failures
- [ ] Disk and snapshot usage within limits
