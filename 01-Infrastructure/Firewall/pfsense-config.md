# FW-01 — Configuration pfSense

## Statut

FW-01 est déployée, configurée et mise à jour. Les interfaces WAN, LAN et OPT1 sont opérationnelles ; les règles de filtrage seront resserrées dans une phase ultérieure.

## Caractéristiques de la machine virtuelle

| Élément | Configuration |
|---|---|
| Nom de la VM | FW-01 |
| vCPU | 1 |
| Mémoire | 2 Go |
| Disque | 10 Go (observé sur le Dashboard pfSense) |
| Système de fichiers | ZFS (observé sur le Dashboard pfSense) |
| Table de partition | GPT |
| Édition | pfSense CE |
| Installation initiale | pfSense CE 2.8.1-RELEASE (amd64) |
| Version actuelle | pfSense CE 2.9.2-RELEASE (amd64) |

## Réseau VMware

Les LAN Segments suivants ont été créés depuis les paramètres d’une VM VMware Workstation, via le bouton **LAN Segments** :

- SOC-Enterprise-LAN
- SOC-Attack-LAN

L’interface WAN est connectée au réseau NAT VMware.

## Interfaces et adressage

| Interface pfSense | Rôle | Connexion / adressage | DHCP |
|---|---|---|---|
| em0 | WAN | NAT VMware (`VMnet8`, `192.168.241.0/24`), DHCPv4 dynamique | Client DHCP |
| em1 | LAN | 10.10.10.1/24, SOC-Enterprise-LAN | 10.10.10.100 à 10.10.10.199 |
| em2 | OPT1 | 10.10.20.1/24, SOC-Attack-LAN | 10.10.20.100 à 10.10.20.199 |

L’adresse WAN est attribuée dynamiquement et ne constitue pas une adresse fixe du lab.

## Réglages système

| Paramètre | Valeur |
|---|---|
| Hostname | FW-01 |
| Domaine | soclab.lan |
| Serveurs DNS | 1.1.1.1, 8.8.8.8 |
| Fuseau horaire | Africa/Dakar |
| DNS Server Override | Activé |

## Règles et accès

- Les options WAN **Block private networks** et **Block bogon networks** sont décochées, car le WAN reçoit une adresse privée via le NAT VMware.
- LAN conserve sa règle de passage par défaut.
- OPT1 dispose temporairement d’une règle : **Pass / Any / source: OPT1 subnets / destination: any**, avec la description Allow Attack-LAN to any (lab temporaire).
- La règle OPT1 est volontairement permissive pour le lab et devra être resserrée lors d’une phase ultérieure.
- L’interface web est accessible depuis Enterprise-LAN à https://10.10.10.1. Le certificat est auto-signé.
- Le mot de passe administrateur par défaut doit être vérifié comme changé (alerte « default value » visible sur les captures locales du 25/12/2026) et n’est pas documenté dans ce dépôt.
