# Décisions techniques et leçons apprises — FW-01

## Décisions techniques

- **UFS recommandé / ZFS observé** : UFS avait été retenu sur le papier pour une VM limitée en RAM, mais le Dashboard de FW-01 indique un déploiement actuel en **ZFS (10 Go)** — écart documenté pour garder la doc alignée avec l’instance réelle.
- **pfSense CE plutôt que Plus** : l’édition communautaire répond aux besoins du lab.
- **Branche stable** : la version stable est privilégiée ; la bêta 26.10 n’est pas utilisée.
- **LAN Segments plutôt que VMnet personnalisés** : cette approche évite les problèmes de communication entre plusieurs interfaces sous VMware Workstation.
- **Domaine soclab.lan plutôt qu’un suffixe .local** : pfSense déconseille .local en raison des conflits possibles avec mDNS/Avahi. Ce domaine servira également pour Active Directory.

## Problèmes rencontrés et solutions

### Téléchargement de paquets interrompu pendant l’installation

Le téléchargement a expiré parce que le WAN n’était pas encore joignable. Cette étape optionnelle a été ignorée, puis la mise à jour a été effectuée après le premier démarrage.

### Interface OPT1 absente après l’installation

OPT1 a été assignée depuis la console pfSense avec l’option 1 (em2), puis son adresse IP a été configurée avec l’option 2.

### Segments Enterprise et Attack inversés

Les segments ont été corrigés après vérification des cartes réseau de FW-01 dans VMware Workstation.

### Assistant de configuration pfSense ignoré

Les réglages nécessaires ont été appliqués manuellement après l’assistant.

### Règle OPT1

Le protocole **Any** est requis pour la règle temporaire : une règle limitée à TCP bloquerait notamment ICMP et DNS.
