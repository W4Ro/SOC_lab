# WIN10-01 — Sysmon

## Statut

Sysmon est installé sur WIN10-01 (Windows 10), membre du domaine soclab.lan.

| Élément | Valeur |
|---|---|
| Adresse IP | 10.10.10.20 |
| DNS configuré | 10.10.10.10 |
| Version Sysmon | 15.31 |
| Version du schéma | 4.50 |
| Configuration | SwiftOnSecurity |
| SHA256 de la configuration | 055FEBC600E6D7448CDF3812307275912927A62B1F94D0D933B64B294BC87162 |

## Vérifications réalisées

La signature de Sysmon a été vérifiée avant l’installation. Les événements suivants ont été observés dans les journaux :

- ID 1 : création de processus ;
- ID 4 : changement d’état du service ;
- ID 22 : requête DNS.

## À faire

- Connecter l’agent Wazuh lorsque la plateforme SIEM sera validée.

## Preuves

![WIN10-01 joint au domaine soclab.lan](screenshots/win10-domain-join.png)

![Installation de Sysmon](screenshots/win10-sysmon-installation.png)

![Événements Sysmon](screenshots/win10-sysmon-events.png)
