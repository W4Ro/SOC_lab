# Relais TCP Wazuh sur Windows

## Objectif

Permettre à WIN10-01 (`10.10.10.20`) de joindre Wazuh via `192.168.241.1:1514` et `192.168.241.1:1515`, sans exposer ces ports au Wi-Fi.

## Pourquoi le relais est nécessaire

Kiri 0.3.4 annonce le support de `-p IP:port:port` sous Windows, mais la publication directe sur `192.168.241.1` échouait avec `Address not available (os error 99)`.

Après publication sur loopback, Kiri réservait aussi les numéros hôtes 1514/1515. Un relais Python ne pouvait donc pas reprendre ces mêmes ports et retournait `WinError 10048`.

## Architecture finale

```text
WIN10-01:1514/1515
        ↓
192.168.241.1:1514/1515  (relais Python)
        ↓
127.0.0.1:11514/11515    (Kiri)
        ↓
conteneur Wazuh:1514/1515
```

## Publication Compose

Dans `%USERPROFILE%\wazuh-docker\single-node\docker-compose.yml` :

```yaml
- "127.0.0.1:11514:1514"
- "127.0.0.1:11515:1515"
```

## Script

Le script versionné est [relais-wazuh.py](scripts/relais-wazuh.py) (copié en local sous `%USERPROFILE%\relais-wazuh.py`).

Il utilise `asyncio.start_server`, écoute explicitement sur `192.168.241.1`, accepte uniquement les clients de `192.168.241.0/24`, puis transporte le flux bidirectionnel vers `127.0.0.1:11514/11515`.

Configuration essentielle :

```python
LISTEN = "192.168.241.1"
TARGET = "127.0.0.1"
PORT_MAP = {1514: 11514, 1515: 11515}
ALLOWED = ipaddress.ip_network("192.168.241.0/24")
```

Le script ne lie donc aucun port à `0.0.0.0` ni à l’adresse Wi-Fi.

## Validation

```powershell
Test-NetConnection 192.168.241.1 -Port 1514
Test-NetConnection 192.168.241.1 -Port 1515
```

Les deux tests ont retourné `True`. Les listeners observés étaient uniquement `192.168.241.1:1514` et `192.168.241.1:1515`.

## Exploitation

Le relais est lancé en arrière-plan avec Python 3.14.3. Journaux :

```text
%USERPROFILE%\relais-wazuh.out.log
%USERPROFILE%\relais-wazuh.err.log
```

Pour l’arrêter :

```powershell
Stop-Process -Id <PID>
```

Il doit être relancé après un redémarrage de l’hôte tant qu’il n’est pas enregistré comme tâche planifiée.

## Sécurité

Aucun port Wazuh n’est publié sur le Wi-Fi. Aucun changement de `.wslconfig` ni utilisation de `netsh portproxy` n’est nécessaire. La règle pare-feu existante reste limitée à `192.168.241.0/24`.
