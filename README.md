# Home Lab

Hands-on network and systems lab by **Mehdi Torkaman Pari** — Junior Network Engineer based in Tehran, Iran.

This repository documents the lab I use to learn by building: routing, switching, DNS, DHCP, VPN, Linux administration, virtualization, storage, VoIP and monitoring — tested here before trusting them in production.

> Sanitized documentation only. No passwords, tokens, public IPs, or private configurations are published.

## Lab components

| Area | Technologies |
|---|---|
| Networking | MikroTik RouterOS, VLANs, firewall, NAT, VPN |
| Core services | DNS, DHCP |
| Systems | Linux system administration, systemd, journald |
| Virtualization | KVM, VMware |
| Storage & backup | TrueNAS, snapshots, backup & recovery |
| VoIP | Asterisk, SIP trunks, extensions |
| Monitoring | Service/host monitoring, log review, alerting practice |
| Support | Network troubleshooting method, documentation |

## What I practice here

- MikroTik firewall and VLAN design for a small office network
- DNS troubleshooting with `dig` and packet capture
- Linux service management with `systemd` and `journalctl`
- WireGuard / VPN access to the lab
- KVM and VMware virtual machines for test services
- TrueNAS datasets, snapshots and restore drills
- Asterisk SIP extensions and call-flow testing
- Backup, recovery and change documentation

## Repository map

- [`docs/lab-overview.md`](docs/lab-overview.md) — architecture and design notes
- [`docs/troubleshooting.md`](docs/troubleshooting.md) — the method I use when "the server is down"
- [`mikrotik/`](mikrotik/) — sanitized RouterOS notes and example patterns
- [`linux/`](linux/) — Linux administration notes and checklists
- [`voip/`](voip/) — Asterisk/SIP lab notes
- [`scripts/`](scripts/) — small, safe helper scripts (read before running)

## Links

- Website: https://mahditorkamanpari.ir
- LinkedIn: https://www.linkedin.com/in/mehdi-torkaman-pari-059478417/
- GitHub: https://github.com/imlilmehdi

## Status

Ongoing since April 2026. Notes are added as experiments are completed and verified in the lab.
