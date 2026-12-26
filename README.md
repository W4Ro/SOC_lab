# SOC Lab

A hands-on cybersecurity lab built to develop and demonstrate practical SOC analyst skills through realistic detection, investigation, and response workflows.

## Overview

This project provides a structured environment to practice SOC operations, detection engineering, threat hunting, and incident response. It is designed as an evolving technical portfolio for cybersecurity and banking-security roles.

## Current Phase

**Phase 1 - Infrastructure Deployment (in progress)**

FW-01, KALI-01, DC-01, and WIN10-01 are deployed. Wazuh is prepared on the host and awaiting startup and validation.

## Architecture

The lab uses segmented Enterprise and Attack networks behind pfSense. The intended Management network remains reserved; Wazuh is temporarily hosted on the local machine during initial deployment. The network design, host inventory, addressing plan, and implementation decisions are documented in [architecture.md](00-Documentation/architecture.md).

A visual architecture diagram will be added as the lab is expanded.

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
- [ ] Phase 1 — Infrastructure (FW-01, KALI-01, DC-01, and WIN10-01 complete; Wazuh validation pending)
- [ ] Phase 2 — Validation
- [ ] Phase 3 — Monitoring
- [ ] Phase 4 — Attack Simulation
- [ ] Phase 5 — Detection Engineering
- [ ] Phase 6 — Incident Response
- [ ] Phase 7 — Threat Hunting
- [ ] Phase 8 — Final Documentation
