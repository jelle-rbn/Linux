# SSH - Troubleshooting

## SSH

### Verbinding

| Commando                                        | Gebruik / Beschrijving               |
| ----------------------------------------------- | ------------------------------------ |
| `ssh user@host`                                 | Verbinden met remote server          |
| `ssh user@host command`                         | Op afstand een commando uitvoeren    |
| `ssh -X user@host`                              | X11 forwarding voor grafische apps   |
| `ssh -v user@host`                              | Verbose mode voor troubleshooting    |
| `ssh -V`                                        | SSH-versie opvragen                  |
| `exit` / `Ctrl-D`                               | Afsluiten van SSH-sessie             |
| `ssh -o HostKeyAlgorithms=+ssh-rsa user@device` | Oude ssh-rsa keys expliciet toestaan |

### Key management & agent

| Commando                                     | Gebruik / Beschrijving                       |
| -------------------------------------------- | -------------------------------------------- |
| `ssh-keygen -t rsa \| ed25519`               | Sleutelpaar genereren (private & public key) |
| `ssh-copy-id -i ~/.ssh/id_rsa.pub user@host` | Public key automatisch naar server kopiëren  |
| `eval $(ssh-agent)`                          | Start ssh-agent                              |
| `ssh-add`                                    | Voeg private key toe aan ssh-agent           |
| `ssh-add -L`                                 | Bekijk toegevoegde keys                      |
| `ssh-add -D`                                 | Verwijder alle keys uit ssh-agent            |
| `scp bron doel`                              | Bestanden kopiëren via SSH                   |

### Bestanden & permissies

| Bestand / Pad            | Functie / Beschrijving        | Permissie / Notitie                          |
| ------------------------ | ----------------------------- | -------------------------------------------- |
| `~/.ssh/`                | Persoonlijke SSH instellingen | `chmod 700 ~/.ssh`                           |
| `~/.ssh/id_rsa`          | Private key                   | `chmod 600 ~/.ssh/id_rsa`                    |
| `~/.ssh/id_rsa.pub`      | Public key                    | world-readable ok                            |
| `~/.ssh/authorized_keys` | Toegelaten public keys        | world-readable ok                            |
| `~/.ssh/known_hosts`     | Opgeslagen fingerprints       | world-readable ok                            |
| `/etc/ssh/ssh_config`    | Globale clientconfig          | root owned                                   |
| `~/.ssh/config`          | Persoonlijke clientconfig     | gebruiker owned                              |
| `/etc/ssh/sshd_config`   | Serverconfig                  | root owned                                   |
| `/etc/ssh/ssh_host_*`    | Host keys van de server       | private = root-only, public = world-readable |

## Troubleshooting cheatsheet

### Interface / link

| Commando                                                              | Uitleg                                                     |
| --------------------------------------------------------------------- | ---------------------------------------------------------- |
| `ip -br l`                                                            | Toont netwerkinterfaces in compacte (“brief”) weergave.    |
| `ip addr show <interface>`                                            | Toont IP-configuratie van een specifieke interface.        |
| `nmcli device status`                                                 | Overzicht van netwerkdevices en hun status.                |
| `nmcli -f IP4 connection show '<connection>'`                         | Toont IPv4-instellingen van een NetworkManager-verbinding. |
| `nmcli connection modify '<connection>' ipv4.addresses <ip>/<prefix>` | Wijzigt het IPv4-adres van een verbinding.                 |
| `nmcli connection down '<connection>'`                                | Zet de verbinding offline.                                 |
| `nmcli connection up '<connection>'`                                  | Activeert de verbinding.                                   |

### Routing / DNS

| Commando                          | Uitleg                                              |
| --------------------------------- | --------------------------------------------------- |
| `ip route`                        | Toont de routing table.                             |
| `cat /etc/resolv.conf`            | Toont ingestelde DNS-servers.                       |
| `resolvectl dns`                  | Toont DNS-servers per interface (systemd-resolved). |
| `ping -c1 <ip>`                   | Stuurt één ping om basisconnectiviteit te testen.   |
| `dig @<dns-server> <name> +short` | Snelle DNS-lookup met compact antwoord.             |
| `nslookup <name> <dns-server>`    | DNS-lookup met nslookup-tool.                       |

### Services / transport

| Commando                                   | Uitleg                                                 |
| ------------------------------------------ | ------------------------------------------------------ |
| `systemctl status <service>`               | Toont status + logs van een service.                   |
| `systemctl is-active <service>`            | Checkt of een service actief is.                       |
| `sudo systemctl start <service>`           | Start een service.                                     |
| `sudo systemctl enable --now <service>`    | Activeert en start een service permanent.              |
| `sudo ss -tulpn \| grep <service-or-port>` | Toont actieve sockets/poorten en bijhorende processen. |

| Commando                                   | Uitleg                                                 |
| ------------------------------------------ | ------------------------------------------------------ |
| `systemctl status <service>`               | Toont status + logs van een service.                   |
| `systemctl is-active <service>`            | Checkt of een service actief is.                       |
| `sudo systemctl start <service>`           | Start een service.                                     |
| `sudo systemctl enable --now <service>`    | Activeert en start een service permanent.              |
| `sudo ss -tulpn \| grep <service-or-port>` | Toont actieve sockets/poorten en bijhorende processen. |

### Firewall (firewalld)

| Commando                                              | Uitleg                               |
| ----------------------------------------------------- | ------------------------------------ |
| `sudo firewall-cmd --list-all`                        | Toont actieve zone + regels.         |
| `sudo firewall-cmd --add-service=http --permanent`    | Voegt HTTP-service toe aan firewall. |
| `sudo firewall-cmd --add-port=<port>/tcp --permanent` | Opent een specifieke TCP-poort.      |
| `sudo firewall-cmd --reload`                          | Herlaadt firewallconfiguratie.       |

### Logs & live follow

| Commando                             | Uitleg                                      |
| ------------------------------------ | ------------------------------------------- |
| `sudo journalctl -fl`                | Toont live logs (volgt realtime).           |
| `sudo journalctl -u <service> -f -l` | Volgt live logs van een specifieke service. |
| `tail -f /var/log/<logfile>`         | Volgt klassieke logfiles realtime.          |

### Config checks

| Commando                                 | Uitleg                       |
| ---------------------------------------- | ---------------------------- |
| `sudo apachectl configtest`              | Controleert Apache-config.   |
| `sudo nginx -t`                          | Test Nginx-config.           |
| `sudo named-checkconf`                   | Controleert BIND named.conf. |
| `sudo named-checkzone <zone> <zonefile>` | Valideert een DNS-zonefile.  |
| `sudo vsftpd -t`                         | Test VSFTPD-configuratie.    |

### Testing clients / network tools

| Commando                              | Uitleg                                      |
| ------------------------------------- | ------------------------------------------- |
| `curl -v http://<ip>[:<port>]/<path>` | HTTP-test met uitgebreide output.           |
| `dig <name> @<dns-server>`            | Standaard DNS-query.                        |
| `nslookup <name> <dns-server>`        | Alternatieve DNS-lookup.                    |
| `nc -vz <ip> <port>`                  | Controleert of een TCP-poort bereikbaar is. |
| `nmap -p <port-range> <ip>`           | Poortscan op host.                          |
