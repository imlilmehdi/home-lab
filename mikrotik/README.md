# MikroTik notes

Sanitized RouterOS patterns practiced in the lab. Replace every placeholder before use; never paste real secrets into git.

## Topics
- VLAN trunk + access ports, inter-VLAN firewall policy (default deny between segments)
- NAT and port-forward review: only what is deliberate and logged
- DHCP server per VLAN, static leases for infrastructure
- DNS: local records for lab services, upstream resolver choice
- VPN remote access to management VLAN only
- Backup: scheduled export + binary backup, stored off-device, restore tested

## Example pattern (placeholder values)
```routeros
# Allow established/related, drop invalid, log + drop the rest from WAN
/ip firewall filter
add chain=input connection-state=established,related action=accept
add chain=input connection-state=invalid action=drop
add chain=input in-interface=WAN action=drop comment="default deny from WAN"
```
