# Lab overview

## Goal
A safe place to break things, understand them, and document the fix — networking first, then Linux, virtualization, storage and VoIP.

## Design principles
1. Segment first: management, servers, clients and lab experiments stay in separate VLANs/subnets.
2. Every change is documented with purpose, steps, verification and rollback.
3. Backups are only trusted after a restore test.
4. Nothing from the lab is exposed to the internet without a deliberate, reviewed rule.
5. Sanitize before publishing: placeholders instead of real addresses, names and secrets.

## Typical topology (sanitized example)
```
Internet
   |
[MikroTik router / firewall]
   |-- VLAN 10  Management
   |-- VLAN 20  Servers (Linux, TrueNAS, Asterisk)
   |-- VLAN 30  Clients
   `-- VLAN 40  Lab experiments (KVM / VMware VMs)
```

## Verification habits
- `ping` / `traceroute` for reachability, `dig` for DNS, `ss -tulnp` for listening services
- RouterOS logs and torch-style checks for traffic questions
- Snapshot before risky changes; restore drill after
