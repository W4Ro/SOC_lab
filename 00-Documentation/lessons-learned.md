# Leçons apprises

## DNS du contrôleur de domaine

| Problème | Cause | Solution |
|---|---|---|
| Échec d’enregistrement DNS du domaine | Un DNS public était configuré en secondaire sur DC-01 | Configurer DC-01 pour utiliser son propre service DNS, puis employer des redirecteurs DNS pour l’accès Internet |

## Mots de passe des comptes de domaine

| Problème | Cause | Solution |
|---|---|---|
| Comptes créés mais désactivés | Les mots de passe ne respectaient pas la longueur minimale | Utiliser des mots de passe conformes à la politique du domaine avant de créer ou d’activer les comptes |

## Groupes intégrés sous Windows en français

| Problème | Cause | Solution |
|---|---|---|
| Nom localisé du groupe Administrateurs du domaine difficile à identifier | Windows Server est en français | Retrouver le groupe par son SID se terminant par -512 plutôt que par son nom localisé |

## Suffixe de domaine Active Directory

| Problème | Cause | Solution |
|---|---|---|
| Risque de conflit avec la découverte réseau | Le suffixe .local est déconseillé par pfSense à cause de mDNS/Avahi | Utiliser soclab.lan pour pfSense et Active Directory |

## Segments réseau VMware

| Problème | Cause | Solution |
|---|---|---|
| Enterprise-LAN et Attack-LAN inversés | Les cartes réseau de FW-01 n’étaient pas associées aux bons segments | Vérifier les cartes réseau de FW-01 dans VMware Workstation, puis corriger l’affectation |

## Publication des ports Docker

| Problème | Cause | Solution |
|---|---|---|
| Services Docker accessibles sur toutes les interfaces de l’hôte | Une publication de port sans adresse de liaison écoute par défaut largement | Lier chaque port à une adresse locale précise selon son usage |

## Événement disque sur DC-01

| Problème | Cause | Solution |
|---|---|---|
| Événement « bloc défectueux » signalé sur DC-01 | À compléter après vérifications | Résultat des vérifications : à compléter |

## Publication Wazuh avec Kiri sous Windows

Le binding direct `192.168.241.1:1514/1515` échouait avec `Address not available (os error 99)`. Après publication loopback, la reprise directe des ports renvoyait `WinError 10048`. La solution validée est de publier Kiri sur `127.0.0.1:11514/11515` et d’utiliser un relais Python limité à `192.168.241.0/24` sur `1514/1515`.
