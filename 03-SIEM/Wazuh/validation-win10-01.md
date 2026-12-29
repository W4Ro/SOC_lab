# Validation Wazuh — WIN10-01

**Date :** 29 décembre 2026  
**Agent :** WIN10-01  
**Adresse :** 10.10.10.20  
**Wazuh :** 4.14.12

## Résultat

La chaîne de supervision Windows est validée :

```text
WIN10-01 → agent Wazuh → relais TCP Windows → Wazuh manager → indexer → dashboard
```

L’agent apparaît **Active** dans le dashboard Wazuh.

## Preuve d’enrôlement

| Élément | Résultat |
|---|---|
| Agent ID | `001` |
| Nom | `WIN10-01` |
| Adresse IP | `10.10.10.20` |
| Version agent | `Wazuh v4.14.12` |
| Système | Windows 10 Enterprise LTSC 2021 |
| Dernier keep-alive | Reçu le 29/12/2026 |
| Inventaire système | Reçu |
| SCA | Exécuté |
| Vulnerability Detection | Alimentée |

![WIN10-01 actif dans Wazuh](../../02-Endpoints/Windows/screenshots/win10-wazuh-agent-active.png)

## Installation de l’agent et collecte Sysmon

![Installation de l'agent Wazuh 4.14.12 et configuration Sysmon sur WIN10-01](screenshots/win10-wazuh-agent-install.png)

## Validation Sysmon

Dans le dashboard : `☰ → Explore → Discover`.

Recherche utilisée :

```text
agent.name:"WIN10-01" AND data.win.system.channel:"Microsoft-Windows-Sysmon/Operational"
```

Un événement Sysmon `Event ID 11` a été reçu et décodé par Wazuh :

- canal : `Microsoft-Windows-Sysmon/Operational` ;
- decoder : `windows_eventchannel` ;
- règle : `92219` ;
- niveau : `6` ;
- groupes : `sysmon`, `sysmon_eid11_detections`, `windows` ;
- MITRE : `T1574.001` et `T1574.002`.

## Analyse de l’alerte 92219

L’événement concernait la création d’une DLL sous `C:\Windows\SoftwareDistribution\Download\...\Metadata\fvereseal.dll`, créée par `svchost.exe` sous `NT AUTHORITY\SYSTEM`.

Le fichier était présent et sa signature Authenticode était `Valid`. Le chemin et le processus sont cohérents avec Windows Update. Aucune exécution suspecte n’a été observée.

**Verdict :** activité probablement légitime de Windows Update, faux positif confirmé après vérification de signature et de contexte.

![Vérification Authenticode et SHA-256 de fvereseal.dll](screenshots/win10-rule-92219-signature-check.png)

## Posture de sécurité (SCA et vulnérabilités)

![Audit SCA CIS Windows 10 Enterprise Benchmark v4.0.0](screenshots/win10-wazuh-sca-cis.png)

![Détection de vulnérabilités WIN10-01](screenshots/win10-wazuh-vulnerabilities.png)

## Suite

- Valider les journaux Windows Security et PowerShell.
- Installer l’agent sur DC-01.
- Passer ensuite aux scénarios Atomic Red Team.
