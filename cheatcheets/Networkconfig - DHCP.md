# Netwerkconfiguratie - DHCP

| Commando                                | Gebruik                               |
| --------------------------------------- | ------------------------------------- |
| `ip a`                                  | Toon netwerkinterfaces en IP-adressen |
| `ip a show dev <interface>`             | Toon specifieke interface             |
| `ip r`                                  | Toon routing table                    |
| `resolvectl dns`                        | Toon DNS-servers                      |
| `ping -c <n> <host>`                    | Test netwerkconnectiviteit (IPv4)     |
| `ping6 -c <n> <host>`                   | Test netwerkconnectiviteit (IPv6)     |
| `traceroute <host>`                     | Toon routerpad naar host              |
| `tracepath <host>`                      | Eenvoudige traceroute zonder root     |
| `dig <host>`                            | DNS query naar host                   |
| `dig +short <host>`                     | Enkel IP van host                     |
| `dig +short @<dns> <host>`              | Query specifieke DNS-server           |
| `nslookup <host> <dns>`                 | Alternatief voor dig                  |
| `getent ahosts <host>`                  | DNS-resolutie testen                  |
| `ip n`                                  | Toon ARP-cache                        |
| `ip n get <ip>`                         | Specifieke ARP entry                  |
| `ip n del <ip> dev <interface>`         | Verwijder ARP entry                   |
| `ip n flush dev <interface>`            | Leeg ARP-cache                        |
| `curl ifconfig.me`                      | Toon extern IP-adres                  |
| `ip a add/del <ip> dev <interface>`     | Tijdelijke IP wijziging               |
| `ip route add/del <route>`              | Routes toevoegen/verwijderen          |
| `ifup <interface>`                      | Breng interface omhoog (Debian)       |
| `ifdown <interface>`                    | Breng interface omlaag (Debian)       |
| `nmcli connection show`                 | Toon NetworkManager profiles          |
| `nmcli connection up <name>`            | Activeer profile                      |
| `nmcli connection modify <name>`        | Wijzig IP/DNS instellingen            |
| `sudo netplan apply`                    | Toepassen Netplan wijzigingen         |
| `hostnamectl set-hostname <naam>`       | Wijzig hostname                       |
| `ip link set <interface> address <mac>` | Wijzig MAC-adres                      |

## DHCP server met ISC KEA

| Commando                                                         | Gebruik                                   |
| ---------------------------------------------------------------- | ----------------------------------------- |
| `sudo dnf install kea`                                           | Installeer Kea op EL                      |
| `sudo apt install kea`                                           | Installeer Kea op Debian/Ubuntu           |
| `systemctl status kea-dhcp4.service`                             | Controleer status DHCPv4 server           |
| `sudo systemctl enable --now kea-dhcp4`                          | Start en activeer DHCPv4 server           |
| `kea-dhcp4 -t /etc/kea/kea-dhcp4.conf`                           | Controleer configuratie op fouten         |
| `sudo ss -uln \| grep ':67'`                                     | Controleer of server luistert op poort 67 |
| `journalctl -flu kea-dhcp4`                                      | Bekijk real-time DHCP logs                |
| `sudo tcpdump -w kea-dhcp.pcap -v -n -i eth1 port 67 or port 68` | Capture DHCP-pakketten                    |
| `tcpdump -r /vagrant/kea-dhcp.pcap -ne#`                         | Bekijk DHCP-pakketten uit pcap bestand    |
