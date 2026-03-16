---
# Troubleshooting a network service
---

De aanpak volgt de TCP/IP-stack van laag tot hoog.

## TL;DR Checklist

**1. Link layer**

- Controleer fysieke verbindingen (kabel/poort-LEDs)

**2. Network layer**

- `ip a` (IP-adressen)
- `ip r` + ping default gateway
- `cat /etc/resolv.conf` + `dig www.google.com @DNS +short`

**3. Transport layer**

- `sudo systemctl status SERVICE.service`
    - `sudo systemctl start/enable SERVICE.service`
- `sudo ss -tlnp` (luisterende poorten)
- `sudo firewall-cmd --list-all`
    - `sudo firewall-cmd --add-service=SERVICE --permanent`
    - `sudo firewall-cmd --add-port=PORT/tcp --permanent`
    - `sudo systemctl restart firewalld`

**4. Application layer**

- `sudo journalctl -f -u SERVICE.service`
- `sudo systemctl restart SERVICE.service` na elke configuratiewijziging

## Algemene richtlijnen

- Gebruik een checklist of automatisering (script, Ansible, Serverspec, …)
- Houd documentatie **up-to-date**
- Wees **grondig** en sla geen stappen over
- Gebruik **foutmeldingen** als aanwijzing
- Werk in **kleine stappen** en verifieer elke wijziging
- **Test** aannames
- Bewaar **back-ups** van configuraties
-  alideer altijd de **syntax** van configuratiebestanden
- Weet welke **logs** relevant zijn
- Gebruik een extra terminal voor **real-time logs** (`journalctl -f`)

## Bottom-up aanpak

1. Link layer: bekabeling, netwerkinterfaces
2. Network layer: IP-configuratie, routing, DNS
3. Transport layer: service-status, poorten, firewall
4. Application layer: configuratie, logs, beschikbaarheid

Deze volgorde per incident consequent volgen.

## Link layer

Controle van fysieke netwerkverbindingen.

- Staat het systeem aan?
- Is de kabel correct aangesloten? (In VirtualBox: _Settings_ → _Network_ → _Advanced_ → _Cable connected_)
- Brandt de LED op NIC en switch?
    - Test indien nodig met een andere kabel
    - Op sommige switches duiden kleuren snelheidsverschillen aan (100Mbps vs 1Gbps)
- Controle via `ip link`
    - `UP` → interface actief
    - `NO-CARRIER` → geen signaal

## Network layer

Correcte communicatie vereist:

- Een geldig **IP-adres**
- Een ingestelde **default gateway**
- Minstens één **DNS-server**

### IP-adres

Configuratie staat in `/etc/sysconfig/network-scripts/ifcfg-IFACE`.<br>
Controle via `ip a`.

Veelvoorkomende problemen:

- **Geen IP-adres** → DHCP niet bereikbaar of weigert lease
- **169.254.x.x** → fallback link-local → geen DHCP
- **IP buiten verwacht bereik** → verkeerd ingesteld, of statisch adres vergeten terug te zetten naar DHCP
- “**Network unreachable**” ondanks correct IP → fout subnetmasker

### Default gateway

Controle via `ip r` (“default via x.y.z.w”).

Typische issues:

- Geen default gateway → vaak ook IP-probleem
- Verkeerde gateway → verkeerde DHCP-configuratie of oude manuele instelling

### DNS

Controleer `/etc/resolv.conf`.<br>
Vergelijkbare problemen als bij de default gateway.

### LAN-connectiviteit testen

- Ping default gateway
- Ping andere host op LAN
- Test DNS: `dig www.google.com @DNS +short`

**Let op:** ICMP kan geblokkeerd zijn door routers/firewalls.

## Transport layer

Is de service actief? Op welke poort luistert zij? Staat de firewall verkeer toe?

### Service en poorten

- Status: `sudo systemctl status SERVICE.service`
- Starten en activeren bij boot:

```bash
sudo systemctl start SERVICE.service
sudo systemctl enable SERVICE.service
```

- Luisterende poorten: `sudo ss -tlnp`
    - Controleer poortnummer en of de service luistert op de juiste interface

### Firewall

- Huidige instellingen: `sudo firewall-cmd --list-all`
- Controleer:
    - Interface opgenomen in zone
    - Service aanwezig in lijst
    - Of de benodigde poort expliciet geopend is

Indien nodig:

```bash
sudo firewall-cmd --add-service=SERVICE --permanent
sudo firewall-cmd --add-port=PORT/tcp --permanent
sudo systemctl restart firewalld
```

## Application layer

### Logs

- `sudo journalctl -f -u SERVICE.service`
- Indien service eigen logfiles heeft: bijv. `/var/log/httpd/error_log`

### Configuratiebestanden

- Maak altijd een backup
- Valideer configuratie (service-afhankelijk, bv. `apachectl configtest`)
- Herstart na wijzigingen:<br>
`sudo systemctl restart SERVICE.service`

### Beschikbaarheid

Test eerst op loopback, daarna vanaf andere hosts.

- Portscan (LAN): `sudo nmap -sS -p PORT HOST`
- Testclients:
    - `curl http://HOST/`
    - `wget http://HOST/`


## VirtualBox networking

### Interface-namen

- Adapter 1 → `enp0s3`
- Adapter 2 → `enp0s8`
- Adapter 3 → `enp0s9`
- Adapter 4 → `enp0s10`

### NAT interface

Typische instellingen:
- IP: 10.0.2.15/24
- Gateway: 10.0.2.2
- DNS: 10.0.2.3

De VM kan **wel** naar internet, maar is **niet bereikbaar** vanaf het hostsysteem.

### Host-only interface

Maakt lokale communicatie tussen host en VM mogelijk.

Standaard:

- Host: 192.168.56.1/24
- DHCP-server: 192.168.56.100
- DHCP-range: 192.168.56.101–254

Statische adressen kiezen uit 192.168.56.2–99.

Configuratiewijzigingen vereisen soms herstart van alle VM’s en VirtualBox.

### Checklist

1. Controleer host-only netwerk in VirtualBox (IP, DHCP consistentie)
2. Controleer of host systeem verwacht IP heeft
3. In VM-instellingen:
    - Adapter ingeschakeld
    - “Cable connected” geactiveerd
    - Juiste host-only netwerk geselecteerd
4. In VM:
    - Controleer IP-adres (DHCP: 192.168.56.101; statisch: 192.168.56.x met 2–99)
5. Test connectiviteit: ping host ↔ VM (rekening houdend met ICMP-filters)

