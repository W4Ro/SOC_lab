# KALI-01 — Validation réseau

## Statut

KALI-01 est connectée au segment **SOC-Attack-LAN** et reçoit une adresse 10.10.20.x par DHCP.

## Validation effectuée

- Ping vers 10.10.20.1 (pfSense) : réussi, 0 % de perte.
- Ping vers 8.8.8.8 (Internet) : réussi, 0 % de perte.

## Note de configuration

KALI-01 a été temporairement connectée à Enterprise-LAN pour accéder à l’interface web pfSense, puis reconnectée à Attack-LAN.

## Preuve

![Connectivité KALI-01](../../06-Reports/screenshots/kali-connectivity.png)
