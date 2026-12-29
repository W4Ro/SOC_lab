# SOC Lab

A hands-on cybersecurity lab built to develop and demonstrate practical SOC analyst skills through realistic detection, investigation, and response workflows.

## Overview

This project provides a structured environment to practice SOC operations, detection engineering, threat hunting, and incident response. It is designed as an evolving technical portfolio for cybersecurity and banking-security roles.

## Current Phase

**Phase 1 Complete — Phase 2/3 Validation in Progress**

FW-01, KALI-01, DC-01, WIN10-01, and Wazuh 4.14.12 (with Kiri 0.3.4) are running. The WIN10-01 agent (`10.10.10.20`) is `Active` in Wazuh with Sysmon events decoded (see [validation-win10-01.md](03-SIEM/Wazuh/validation-win10-01.md)). Next steps: validate Windows Security/PowerShell logs and enroll DC-01.

## Architecture

The lab uses segmented Enterprise and Attack networks behind pfSense. The intended Management network remains reserved; Wazuh is temporarily hosted on the local machine during initial deployment. The network design, Mermaid diagram, host inventory, addressing plan, and implementation decisions are documented in [architecture.md](00-Documentation/architecture.md).

## Repository Structure

| Folder | Purpose |
|---|---|
| `00-Documentation/` | Architecture, roadmap, objectives, lessons learned |
| `01-Infrastructure/` | FW-01 (pfSense), DC-01 (Active Directory), KALI-01 |
| `02-Endpoints/` | Windows endpoint telemetry (Sysmon) |
| `03-SIEM/` | Wazuh deployment notes |
| `02-Validation/` – `07-Threat-Hunting/` | Reserved phase folders aligned with the roadmap |
| `06-Reports/screenshots/` | Summary/report screenshots (component captures live next to their docs) |

## Technologies

- VMware Workstation
- WSL2 / Docker Desktop
- Windows Server
- Windows 10
- Wazuh
- OpenSearch
- Sysmon
- Sigma
- MITRE ATT&CK

## Roadmap

- [x] Phase 0 — Design
- [x] Phase 1 — Infrastructure (FW-01, KALI-01, DC-01, WIN10-01, and Wazuh active)
- [ ] Phase 2 — Validation
- [ ] Phase 3 — Monitoring (WIN10-01 + Sysmon active; Security/PowerShell logs & DC-01 pending)
- [ ] Phase 4 — Attack Simulation
- [ ] Phase 5 — Detection Engineering
- [ ] Phase 6 — Incident Response
- [ ] Phase 7 — Threat Hunting
- [ ] Phase 8 — Final Documentation
