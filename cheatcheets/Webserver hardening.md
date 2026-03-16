# Webserver hardening

## Firewall management

| **Commando**                                                            | **Gebruik**                                  |
| ----------------------------------------------------------------------- | -------------------------------------------- |
| `systemctl status firewalld`                                            | Controleer status van de firewallservice     |
| `sudo systemctl enable --now firewalld`                                 | Start en activeer firewalld                  |
| `sudo firewall-cmd --list-all`                                          | Toon volledige configuratie van actieve zone |
| `firewall-cmd --get-zones`                                              | Toon alle beschikbare zones                  |
| `firewall-cmd --get-active-zones`                                       | Toon zones en gekoppelde interfaces          |
| `sudo firewall-cmd --list-services`                                     | Toon toegestane services                     |
| `sudo firewall-cmd --add-service=http [--permanent]`                    | Sta service toe                              |
| `sudo firewall-cmd --add-port=8080/tcp [--permanent]`                   | Sta specifieke poort toe                     |
| `sudo firewall-cmd --reload`                                            | Herlaad configuratie                         |
| `sudo firewall-cmd --add-interface=eth0 --zone=public`                  | Interface koppelen aan zone                  |
| `sudo firewall-cmd --remove-interface=eth1 --zone=public`               | Interface verwijderen                        |
| `sudo firewall-cmd --panic-on`                                          | Alle verkeer blokkeren                       |
| `sudo firewall-cmd --panic-off`                                         | Panic mode uitschakelen                      |
| `sudo firewall-cmd --zone=external --change-interface=eth0 --permanent` | Interface aan andere zone toewijzen          |
| `sudo firewall-cmd --permanent --new-policy=internal-external`          | Nieuwe zonepolicy aanmaken                   |
| `sudo sysctl -p`                                                        | IP-forwarding herladen                       |

## SELinux

| **Commando**                           | **Gebruik**                                           | **Voorbeeld**                                                                   |
| -------------------------------------- | ----------------------------------------------------- | ------------------------------------------------------------------------------- |
| `getenforce`                           | Toont huidige SELinux-modus                           | `getenforce`                                                                    |
| `setenforce [0 / 1]`                   | Wijzig modus tijdelijk (0=permissive, 1=enforcing)    | `sudo setenforce 1`                                                             |
| `sestatus`                             | Toon uitgebreide SELinux-status                       | `sestatus`                                                                      |
| `cat /sys/fs/selinux/enforce`          | Toon of enforcing actief is (1=true, 0=false)         | `cat /sys/fs/selinux/enforce`                                                   |
| `ls -Z`                                | Toon SELinux-context van bestanden                    | `ls -lZ /var/www/html`                                                          |
| `ps -Z`                                | Toon SELinux-context van processen                    | `ps -eZ`                                                                        |
| `ss -Z`                                | Toon SELinux-context van netwerkpoorten/processen     | `sudo ss -tlnZ`                                                                 |
| `id -Z`                                | Toon SELinux-identiteit van gebruiker                 | `id -Z`                                                                         |
| `chcon`                                | Wijzig SELinux-context van bestand/map                | `sudo chcon -R -t public_content_t /var/www/html/fileshare`                     |
| `restorecon`                           | Herstel standaard-context van bestand/map             | `sudo restorecon -R /var/www/html`                                              |
| `semanage fcontext`                    | Beheer standaard-contexten voor paden                 | `sudo semanage fcontext -a -t public_content_t '/var/www/html/fileshare(/.*)?'` |
| `semanage port -l`                     | Toon poortlabels beheerd door SELinux                 | `sudo semanage port -l \| grep 80`                                              |
| `semanage user -l`                     | Toon SELinux gebruikers- en roltoewijzingen           | `sudo semanage user -l`                                                         |
| `getfattr`                             | Toon uitgebreide attributen (labels) van bestanden    | `getfattr -d -n security.selinux file.txt`                                      |
| `getsebool -a`                         | Toon alle SELinux-booleans en status                  | `getsebool -a \| grep httpd`                                                    |
| `getsebool [boolean]`                  | Toon specifieke boolean                               | `getsebool httpd_can_network_connect_db`                                        |
| `setsebool [-P] [boolean] on/off`      | Wijzig boolean (met -P permanent)                     | `sudo setsebool -P httpd_can_network_connect_db on`                             |
| `semanage boolean -l`                  | Toon en beschrijf alle booleans                       | `sudo semanage boolean -l \| grep httpd`                                        |
| `ausearch`                             | Zoek in SELinux auditlogs                             | `sudo ausearch -m AVC,USER_AVC -ts today`                                       |
| `grep denied /var/log/audit/audit.log` | Zoek handmatig naar geweigerde acties                 | `sudo grep denied /var/log/audit/audit.log`                                     |
| `sealert -l <ID>`                      | Toon gedetailleerde uitleg van setroubleshoot melding | `sealert -l ad1f25d6-6473-4af5-945a-2246b64eecf5`                               |
| `journalctl -t setroubleshoot`         | Bekijk SELinux gerelateerde foutmeldingen in journal  | `sudo journalctl -t setroubleshoot`                                             |
