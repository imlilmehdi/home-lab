# Lab overview

## Goal

A safe place to break things, understand them, and document the fix — networking first, then Linux, virtualization, storage and VoIP.

## How to read this document

This page organizes the lab like a small enterprise network so the design decisions are easy to review. It is **sanitized reference documentation**, not a production inventory:

- **Documented practice** means the repository already contains notes, a checklist or a repeatable check for the area.
- **Reference design** means an example architecture or decision pattern; it does not prove that the exact component, address plan or protocol is deployed.
- Real addresses, hostnames, credentials, trunk details and private configurations are intentionally omitted.
- A design moves from reference to documented practice only after a lab exercise records its purpose, steps, verification and rollback.

## Design principles

1. Segment first: management, servers, clients and lab experiments stay in separate VLANs/subnets.
2. Default to no inter-segment or internet exposure; every exception needs a purpose and an owner.
3. Every change is documented with purpose, steps, verification and rollback.
4. Backups are only trusted after a restore test.
5. Sanitize before publishing: placeholders instead of real addresses, names and secrets.

## Reference topology

The VLAN IDs and roles below are a sanitized example, not the private addressing plan.

```mermaid
flowchart TB
    Internet --> Edge[MikroTik router / firewall]
    Edge --> Mgmt[VLAN 10<br/>Management]
    Edge --> Servers[VLAN 20<br/>Linux · TrueNAS · Asterisk]
    Edge --> Clients[VLAN 30<br/>Clients]
    Edge --> Experiments[VLAN 40<br/>KVM / VMware experiments]
    Remote[Remote administrator] -. VPN to management only .-> Edge
```

## Architecture areas

| Area | Status in this repository | Design focus | Verification habit |
|---|---|---|---|
| Network topology | Reference design | One edge router/firewall, separate management, server, client and experiment segments | Confirm each interface/VLAN role before testing reachability |
| VLAN architecture | Documented practice | Trunk and access-port patterns; infrastructure separated from clients and experiments | Check VLAN membership, then test allowed and denied paths |
| Inter-VLAN routing | Documented practice | Routing is paired with default-deny firewall policy between segments; exceptions are narrow and deliberate | Test source, destination, port and return path; review logs |
| MikroTik firewall | Documented practice | Stateful input/forward policy, invalid-traffic handling, reviewed NAT and port forwards | Export before change, test from WAN and each segment, keep rollback ready |
| DHCP | Documented practice | DHCP per VLAN with static leases for infrastructure | Verify lease, gateway, DNS option and renewal behaviour |
| DNS | Documented practice | Local records for lab services and a deliberate upstream resolver choice | Compare `dig` answers from the client and directly from the resolver |
| VPN | Reference design | Remote access should terminate with management-only reach, strong identity and logging; WireGuard and IPsec are protocol options to evaluate, not documented deployments here | Verify tunnel routes, DNS behaviour, denied non-management segments and revocation |
| Network segmentation | Documented practice | Management, servers, clients and experiments have separate trust boundaries | Negative tests matter: confirm blocked paths stay blocked |
| Linux server administration | Documented practice | systemd/journald, SSH review, firewall review, disk/memory and failed-unit checks | `systemctl`, `journalctl`, `ss`, disk and memory checks |
| Virtualization | Documented practice | KVM and VMware used for isolated lab services and experiments | Snapshot before risky work; verify network attachment and restore path |
| VoIP | Documented practice | Asterisk/SIP extensions, internal call flow, trunk concepts and NAT/audio troubleshooting | Registration, two-way audio and hangup handling on test calls |
| Monitoring | Documented practice | Log review, listening-service checks and documented troubleshooting; no specific monitoring platform is claimed here | Check service state, logs, reachability and recent failures |
| Backup and recovery | Documented practice | RouterOS exports/backups off-device, TrueNAS snapshots and restore drills | A backup counts only after a restore has been verified |

## Inter-VLAN decision pattern

For every permitted flow, document:

1. Source segment and destination service.
2. Protocol and port.
3. Business or lab purpose.
4. Logging expectation.
5. Verification test, including one path that must remain denied.
6. Rollback step.

This keeps routing from becoming implicit permission: reachability and authorization are separate decisions.

## Core-service notes

- **DHCP:** infrastructure receives predictable leases; client pools stay inside their own segment.
- **DNS:** a name resolving is not proof that the service is healthy. Separate DNS, route and listening-socket checks during troubleshooting.
- **VPN:** protocol selection should follow client support, identity/revocation needs, NAT behaviour and operational visibility. This repository does not claim a live WireGuard or IPsec deployment.
- **Management access:** prefer VPN plus a restricted management segment over exposing device administration to client networks or the internet.

## Verification habits

- `ping` / `traceroute` for reachability, `dig` for DNS, `ss -tulnp` for listening services.
- RouterOS logs and traffic checks for policy questions.
- Snapshot before risky changes; restore drill afterwards.
- Record the root cause, fix, verification result and rollback in the relevant note.

See [`troubleshooting.md`](troubleshooting.md) for the ordered fault-isolation method.
