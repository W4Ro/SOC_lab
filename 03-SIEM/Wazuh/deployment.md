# Wazuh — Déploiement

## Statut

**Opérationnel pour WIN10-01 (validé le 29/12/2026).** Wazuh 4.14.12 fonctionne sur l’hôte avec le moteur Kiri 0.3.4 ; l’agent WIN10-01 (`10.10.10.20`) est `Active` et des événements Sysmon sont décodés dans le dashboard.

## Préparation réalisée

- Le dépôt wazuh-docker version 4.14.12 a été cloné.
- Les certificats nécessaires ont été générés localement et ne sont pas versionnés.
- Le fichier de configuration WSL2 prévoit 6 Go de mémoire, 4 Go de swap et vm.max_map_count=262144.

![Préparation Kiri 0.3.4, vm.max_map_count et clone wazuh-docker v4.14.12](screenshots/wazuh-kiri-prep.png)

## Exposition réseau restreinte

| Ports | Liaison |
|---|---|
| 1514, 1515 (relais TCP Python) | `192.168.241.1` (VMnet8 privée, clients limités à `192.168.241.0/24`) |
| 11514, 11515 (Kiri interne) | `127.0.0.1` uniquement (redirige vers `1514/1515` du conteneur Wazuh) |
| 514, 55000, 9200, 443 | `127.0.0.1` uniquement |

Seules des adresses privées RFC 1918 du réseau VMware local sont documentées pour la reproductibilité du TP ; aucun secret, certificat ni adresse publique n’est versionné.

Voir [relay-windows.md](relay-windows.md) et [validation-win10-01.md](validation-win10-01.md).

## À faire

- Vérifier que tous les mots de passe par défaut sont modifiés.
- Valider les journaux Windows Security et PowerShell sur WIN10-01.
- Déployer et valider l’agent Wazuh sur DC-01.
