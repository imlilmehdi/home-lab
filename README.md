# Home Lab

Sanitized documentation from the hands-on network and systems lab of **Mehdi Torkaman Pari**, a network engineer and infrastructure specialist based in Tehran, Iran.

The lab is used to test routing, switching, DNS, DHCP, VPN, Linux administration, virtualization, storage, VoIP and monitoring before trusting a design elsewhere.

> Documentation only. Passwords, tokens, public addresses and private configurations are intentionally omitted.

## Overview

The repository records design principles, repeatable checks and troubleshooting methods rather than a copy of a production network. Example addresses, names and rules are placeholders and must be adapted and reviewed before use.

## Lab areas

| Area | Technologies and practice |
|---|---|
| Networking | MikroTik RouterOS, VLANs, firewall policy, NAT, VPN |
| Core services | DNS and DHCP |
| Systems | Linux administration, systemd and journald |
| Virtualization | KVM and VMware |
| Storage and backup | TrueNAS, snapshots, backup and restore practice |
| VoIP | Asterisk, SIP extensions and trunk concepts |
| Operations | Monitoring, log review and documented troubleshooting |

## Reference architecture

The sanitized reference example separates management, servers, clients and experiments into different VLANs. Inter-segment access is deliberate and reviewed; lab services are not exposed to the internet by default. This is a documentation model, not a claim that every component or protocol named in the notes is currently deployed. See [`docs/lab-overview.md`](docs/lab-overview.md) for the topology, evidence status, design decisions and verification checks for each area.

## Repository structure

- [`docs/lab-overview.md`](docs/lab-overview.md) — enterprise-style reference architecture, evidence status and verification checks
- [`docs/troubleshooting.md`](docs/troubleshooting.md) — link, route, DNS, service, packet and MTU checks
- [`mikrotik/`](mikrotik/) — sanitized RouterOS patterns
- [`linux/`](linux/) — administration commands and checklists
- [`voip/`](voip/) — Asterisk/SIP lab notes
- [`scripts/health-check.sh`](scripts/health-check.sh) — read-only Linux health snapshot

## Usage

Read the notes for the relevant area first. The only executable helper is the read-only health check:

```bash
bash scripts/health-check.sh
```

It prints host, disk, memory, listening-service and failed-unit information. Review any script before running it on a real system.

## Security considerations

- Replace every placeholder before applying an example.
- Keep management access restricted and prefer VPN access to management segments.
- Store RouterOS exports and backups off-device and test restoration.
- Never commit trunk credentials, SSH keys, passwords, tokens or private addressing plans.

## Status and roadmap

Ongoing since April 2026. Future notes should be added only after the experiment has been completed and verified in the lab, with purpose, steps, verification and rollback recorded. Planned or reference-only designs must stay labelled as such until there is evidence from a completed lab exercise.

## Links

- Website: https://mahditorkamanpari.ir
- LinkedIn: https://www.linkedin.com/in/mehdi-torkaman-pari-059478417/
- GitHub: https://github.com/imlilmehdi

## License

No license file is included. The documentation is published for portfolio review; reuse requires the author's permission.
