# Architecture — SOC Lab

## Vue d'ensemble

Ce lab reproduit un environnement d'entreprise simplifié, segmenté en trois zones réseau distinctes derrière un firewall pfSense. Il permet de pratiquer la détection, l'investigation et la réponse à incident dans des conditions proches du réel.

Méthodologie adoptée : **conception avant déploiement**
(Conception → Infrastructure → Validation → Monitoring → Attaques → Détection → Investigation → Documentation)

## Schéma réseau

```mermaid
flowchart TB
    INET["Internet"] --> NAT["VMware NAT"]
    NAT --> FW["FW-01 (pfSense CE)"]

    subgraph ENT["Enterprise-LAN (10.10.10.0/24)"]
        DC["DC-01 · Windows Server 2019 · 10.10.10.10"]
        WIN["WIN10-01 · Windows 10 + Sysmon · 10.10.10.20"]
    end

    subgraph ATK["Attack-LAN (10.10.20.0/24)"]
        KALI["KALI-01 · Kali Linux · 10.10.20.x (DHCP)"]
    end

    subgraph MGMT["Management-LAN (10.10.30.0/24 - réservé)"]
        WAZUH["WAZUH-01 · Docker/WSL2 · 10.10.30.10 (réservé)"]
    end

    FW -->|"LAN em1 (.1)"| ENT
    FW -->|"OPT1 em2 (.1)"| ATK
    FW -.->|"Réservé"| MGMT
```

## Justification des choix

### Segmentation réseau dès la Phase 1

Trois zones distinctes plutôt qu'un réseau plat unique :

- **Enterprise-LAN** : les machines « production » (contrôleur de domaine et poste utilisateur).
- **Attack-LAN** : la machine attaquante (Kali), isolée du reste.
- **Management-LAN** : réservé aux outils SOC (Wazuh, puis potentiellement TheHive, Cortex et MISP).

Le choix est de garder Kali segmenté dès le début plutôt que sur le même réseau que ses cibles. Cela permet de documenter, dès la première phase, la détection de mouvement latéral et de pivot réseau — techniques MITRE ATT&CK valorisées en entretien — avec des règles pfSense volontairement permissives au départ, puis resserrées progressivement lors des phases ultérieures.

Le réseau Management est réservé dès maintenant même si Wazuh s'exécute initialement dans Docker/WSL2 sur l'hôte. Cela évite de renuméroter l'architecture lorsque les outils SOC seront déployés sur une VM dédiée.

### Accès Internet

pfSense assure le point de sortie Internet unique via une interface WAN connectée au réseau NAT de VMware Workstation, et non en mode Bridged. Cette configuration isole le lab du réseau domestique réel. pfSense assure ensuite le NAT sortant pour chacun des trois réseaux internes afin de permettre :

- les mises à jour et l'activation Windows ;
- l'installation des agents Wazuh, de Sysmon et des outils Atomic Red Team ;
- l'exécution de `apt update` sur Kali.

Une fois l'installation terminée, l'accès Internet pourra être restreint par des règles pfSense, par exemple pendant un scénario d'attaque afin de limiter le bruit dans les journaux.

### Implémentation VMware Workstation

Les segments isolés Enterprise-LAN et Attack-LAN sont créés avec la fonctionnalité **LAN Segments** de VMware Workstation Pro, depuis les paramètres d’une VM via le bouton **LAN Segments**, plutôt qu'avec des VMnet personnalisés numérotés. Ce choix évite les problèmes de communication bidirectionnelle rencontrés avec plusieurs VMnet personnalisés et n'interfère pas avec la configuration réseau de la machine hôte. Management-LAN reste réservé pour une phase ultérieure.

### Choix des systèmes d'exploitation

- **Windows Server 2019** : support étendu de sécurité valide jusqu'en janvier 2029.
- **Windows 10** : support standard terminé le 14 octobre 2025 ; utilisé uniquement dans un environnement de lab isolé, sans exposition, à des fins pédagogiques.

## Inventaire des machines

| Machine | OS | IP | RAM | vCPU | Rôle | Réseau |
|---|---|---|---:|---:|---|---|
| FW-01 | pfSense CE | `.1` sur chaque réseau | 2 Go | 1 | Firewall / routeur | — |
| DC-01 | Windows Server 2019 | `10.10.10.10` | 3 Go | 2 | Active Directory | Enterprise-LAN |
| WIN10-01 | Windows 10 | `10.10.10.20` | 3 Go | 2 | Poste utilisateur + Sysmon | Enterprise-LAN |
| KALI-01 | Kali Linux | `10.10.20.10` | 2 Go | 2 | Attaquant | Attack-LAN |
| WAZUH-01 | Wazuh (Docker/WSL2) | `10.10.30.10` (réservé) | 6–8 Go | — | SIEM / SOC | Management-LAN |

**Contrainte RAM (16 Go total)** : ne jamais faire tourner toutes les machines simultanément. Démarrer uniquement celles nécessaires au scénario testé — par exemple, DC-01 + WIN10-01 + WAZUH-01 pour tester une détection, ou KALI-01 + WIN10-01 + WAZUH-01 pour un test d'attaque simple.

## Configuration mémoire de l'hôte

Exemple de paramètres à appliquer localement dans `.wslconfig` pour WSL2/Docker Desktop :

```ini
[wsl2]
memory=6GB
processors=4
swap=4GB
swapfile=C:\wsl-swap.vhdx
```

> Ce fichier reste local à l'hôte et ne doit pas être ajouté au dépôt.

## Statut

Phase actuelle : **Phase 1 — Infrastructure**.

Cette architecture sera validée et éventuellement ajustée lors du passage en Phase 1 (déploiement infrastructure).

## État d'implémentation

Le design réseau initial est implémenté sans écart de plan d’adressage :

- WAN est connecté au NAT VMware (`VMnet8`, `192.168.241.0/24`).
- LAN utilise le sous-réseau `10.10.10.0/24`.
- OPT1 utilise le sous-réseau `10.10.20.0/24`.
- Management-LAN (`10.10.30.0/24`) reste réservé.

FW-01 est opérationnelle avec ses trois interfaces configurées et KALI-01 est validée sur Attack-LAN. La règle OPT1 temporaire autorise Attack-LAN vers toute destination ; elle sera resserrée dans une phase ultérieure. DC-01 et WIN10-01 sont déployés.

### Déviation temporaire — Wazuh

Wazuh 4.14.12 fonctionne temporairement sur l’hôte avec Kiri 0.3.4 (`127.0.0.1:11514/11515`), exposé aux VMs du lab via un relais TCP Python sur l’interface VMnet8 privée (`192.168.241.1:1514/1515`, clients limités à `192.168.241.0/24`), plutôt que sur une VM `WAZUH-01` dédiée. Management-LAN et l’adresse `10.10.30.10` restent réservés pour ce futur déploiement. WIN10-01 (`10.10.10.20`) est actif dans Wazuh ; DC-01 reste à enrôler.
