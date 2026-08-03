# SOC Lab Roadmap

## Phase 1 — Infrastructure Core

- [ ] Define the lab architecture and network segmentation.
- [ ] Deploy the VMware Workstation lab environment.
- [ ] Prepare Windows Server and Windows 11 systems.
- [ ] Configure WSL2 and Docker Desktop where required.
- [ ] Deploy the initial Wazuh and OpenSearch stack.

## Phase 2 — Detection Engineering

- [ ] Install and configure Sysmon on Windows endpoints.
- [ ] Ingest endpoint telemetry into the SIEM.
- [ ] Create initial Sigma-based detection use cases.
- [ ] Map detections to MITRE ATT&CK techniques.
- [ ] Test and document alert validation procedures.

## Phase 3 — Network Detection

- [ ] Define network telemetry requirements.
- [ ] Deploy selected network monitoring components.
- [ ] Collect and centralize network events.
- [ ] Create network-focused detection use cases.
- [ ] Validate visibility with controlled traffic simulations.

## Phase 4 — Incident Response

- [ ] Define an incident triage workflow.
- [ ] Create incident response playbooks.
- [ ] Run controlled incident simulations.
- [ ] Document investigations and remediation actions.
- [ ] Produce concise incident reports.

## Phase 5 — Threat Hunting / Purple Team

- [ ] Define threat-hunting hypotheses using MITRE ATT&CK.
- [ ] Execute controlled adversary simulations.
- [ ] Investigate generated telemetry and identify gaps.
- [ ] Improve detections based on findings.
- [ ] Publish lessons learned and portfolio-ready case studies.
