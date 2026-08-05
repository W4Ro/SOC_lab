# FW-01 — Configuration pfSense

## Statut

FW-01 est déployée et ses interfaces WAN, LAN et OPT1 sont configurées. La finalisation de la configuration via l’interface web reste à effectuer.

## Caractéristiques de la machine virtuelle

| Élément | Configuration |
|---|---|
| Nom de la VM | FW-01 |
| vCPU | 1 |
| Mémoire | 2 Go |
| Disque | 12 Go |
| Système de fichiers | UFS |
| Table de partition | GPT |
| Version | pfSense CE 2.8.1-RELEASE (amd64) |

## Réseau VMware

Les LAN Segments suivants ont été créés dans VMware Workstation :

- SOC-Enterprise-LAN
- SOC-Attack-LAN

L’interface WAN est connectée au réseau NAT VMware.

## Interfaces et adressage

| Interface pfSense | Rôle | Connexion / adressage | DHCP |
|---|---|---|---|
| em0 | WAN | NAT VMware, DHCPv4 dynamique (exemple observé : 192.168.241.137/24) | Client DHCP |
| em1 | LAN | 10.10.10.1/24, SOC-Enterprise-LAN | 10.10.10.100 à 10.10.10.199 |
| em2 | OPT1 | 10.10.20.1/24, SOC-Attack-LAN | 10.10.20.100 à 10.10.20.199 |

L’adresse WAN est attribuée dynamiquement et ne constitue pas une adresse statique du lab.

## Décisions techniques

- **UFS plutôt que ZFS** : adapté à la VM limitée à 2 Go de mémoire.
- **pfSense CE plutôt que pfSense Plus** : version communautaire retenue pour le lab.
- **pfSense CE 2.8.1-RELEASE** : version stable installée pour le déploiement initial.

## Étapes restantes

- Finaliser la configuration dans l’interface web pfSense.
- Définir les règles de firewall.
- Vérifier et ajuster la configuration DNS.
- Activer et valider OPT1 côté interface graphique.
