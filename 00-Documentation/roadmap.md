# Roadmap — SOC Lab

Méthodologie : chaque phase est validée avant de passer à la suivante (« design before deploy »). Aucune phase n'est lancée en parallèle d'une autre au démarrage.

---

## Phase 0 — Conception

- [x] Initialiser le dépôt GitHub (structure, README)
- [x] Concevoir l'architecture réseau (architecture.md)
- [x] Définir l'inventaire des machines (OS, IP, RAM, rôle)
- [x] Définir le plan d'adressage IP
- [ ] Réaliser un diagramme d'architecture visuel (Draw.io / Excalidraw)

**Livrable :** 00-Documentation/architecture.md complet et validé.

---

## Phase 1 — Infrastructure

- [ ] Créer les LAN Segments VMware (Enterprise-LAN, Attack-LAN, Management-LAN)
- [x] Déployer FW-01 (pfSense) et configurer WAN/LAN/OPT1
- [ ] Déployer DC-01 (Windows Server 2019) et promouvoir en contrôleur de domaine
- [ ] Déployer WIN10-01 (Windows 10) et joindre au domaine
- [ ] Déployer KALI-01 (Kali Linux) sur Attack-LAN
- [ ] Configurer .wslconfig (memory/swap) et déployer Wazuh via Docker

**Livrable :** toutes les machines opérationnelles et capables de communiquer selon le plan réseau défini en Phase 0.

---

## Phase 2 — Validation

- [ ] Vérifier la connectivité entre chaque zone réseau (ping, routes)
- [ ] Vérifier les règles pfSense (accès Internet sortant, isolation entre zones)
- [ ] Vérifier que DC-01 et WIN10-01 sont bien joints au domaine
- [ ] Vérifier l'accès au dashboard Wazuh depuis le réseau Management-LAN

**Livrable :** checklist de validation infrastructure entièrement cochée.

---

## Phase 3 — Monitoring

- [ ] Installer Sysmon sur WIN10-01 (config SwiftOnSecurity)
- [ ] Installer l'agent Wazuh sur DC-01 et WIN10-01
- [ ] Vérifier la remontée des logs (Security Events, Sysmon, PowerShell) dans Wazuh
- [ ] Configurer les premiers dashboards Wazuh/OpenSearch

**Livrable :** logs visibles et exploitables dans le dashboard Wazuh.

---

## Phase 4 — Attaques

- [ ] Exécuter des tests Atomic Red Team depuis KALI-01 (T1059 PowerShell, etc.)
- [ ] Documenter chaque scénario d'attaque avec mapping MITRE ATT&CK
- [ ] Capturer les logs générés par chaque attaque

**Livrable :** 04-Attack-Simulation/ renseigné avec les scénarios exécutés.

---

## Phase 5 — Détection

- [ ] Écrire des règles Sigma personnalisées pour chaque scénario d'attaque
- [ ] Intégrer les règles dans Wazuh
- [ ] Vérifier que chaque attaque simulée génère une alerte correspondante

**Livrable :** 05-Detection-Engineering/ avec règles Sigma et preuves de détection.

---

## Phase 6 — Investigation

- [ ] Réaliser un exercice de threat hunting basé sur une hypothèse (ex. : usage suspect de PowerShell)
- [ ] Documenter la méthodologie et les requêtes utilisées
- [ ] Rédiger un rapport d'investigation type SOC (triage → analyse → conclusion)

**Livrable :** 06-Incident-Response/ avec au moins un rapport d'investigation complet.

---

## Phase 7 — Threat Hunting

- [ ] Définir des hypothèses de chasse basées sur MITRE ATT&CK
- [ ] Exécuter des simulations adverses contrôlées
- [ ] Identifier les écarts de visibilité et de détection
- [ ] Améliorer les règles à partir des résultats

**Livrable :** 07-Threat-Hunting/ avec au moins un rapport complet.

---

## Phase 8 — Documentation finale

- [ ] Compléter le README principal avec captures d'écran et statut à jour
- [ ] Rédiger un rapport de synthèse du projet (architecture, résultats, apprentissages)
- [ ] Ajouter les diagrammes finaux (architecture, flux de détection)

**Livrable :** dépôt complet, prêt à être présenté en entretien.

---

## Statut actuel

**Phase en cours : Phase 1 — Infrastructure**

Dernière mise à jour : le 5 août 2026 — FW-01 est opérationnelle avec ses trois interfaces (WAN, LAN et OPT1) configurées. Prochaine étape : création de DC-01.
