# Wazuh — Préparation du déploiement

## Statut

**En cours — non validé.** Wazuh est préparé sur l’hôte avec le moteur Kiri 0.3.4 ; le démarrage et la validation de la plateforme restent à effectuer.

## Préparation réalisée

- Le dépôt wazuh-docker version 4.14.12 a été cloné.
- Les certificats nécessaires ont été générés localement et ne sont pas versionnés.
- Le fichier de configuration WSL2 prévoit 6 Go de mémoire, 4 Go de swap et vm.max_map_count=262144.

## Exposition réseau restreinte

| Ports | Liaison prévue |
|---|---|
| 1514, 1515 | Interface VMnet8 locale uniquement |
| 514, 55000, 9200, 443 | 127.0.0.1 uniquement |

Les adresses précises ne sont volontairement pas documentées afin de ne pas exposer la configuration réseau de l’hôte.

## À faire

- Démarrer et valider la pile Wazuh.
- Modifier les mots de passe par défaut.
- Configurer le pare-feu Windows de l’hôte.
- Déployer et valider les agents Wazuh.
