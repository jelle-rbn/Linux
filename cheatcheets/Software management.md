# H3 - Software management

## Language / keyboard settings

| Task                                           | Command                               |
| :--------------------------------------------- | :------------------------------------ |
| check language settings                        | `localectl status`                    |
| change keyboard layout to azerty (temporarily) | `sudo loadkeys be-latin1`             |
| Set new keymap to azerty (permanent)           | `sudo localectl set-keymap be-latin1` |
| Set X11-layout (permanent)                     | `sudo localectl set-x11-keymap be`    |

## Application-level package managers

- **pip** - Python
- **npm** - JavaScript
- **CTAN** - (La)TeX
- **Gem** - Ruby

## Container-based package managers

Install package inside container

- Flatpak (o.a. Red Hat)
- Snap (Canonical)

| Context            | Gebruik               | Commando                    |
| ------------------ | --------------------- | --------------------------- |
| **Debian/Ubuntu**  | Installeer pakket     | `sudo apt install <pkg>`    |
|                    | Verwijder pakket      | `sudo apt remove <pkg>`     |
| **Red Hat/Fedora** | Installeer pakket     | `sudo dnf install <pkg>`    |
|                    | Zoek afhankelijkheid  | `dnf provides '*libXYZ*'`   |
| **Python (pip)**   | Lijst pakketten       | `pip list`                  |
|                    | Installeer pakket     | `pip install <pkg>`         |
|                    | Verwijder pakket      | `pip uninstall <pkg>`       |
|                    | Virtual env aanmaken  | `python3 -m venv .venv`     |
|                    | Virtual env activeren | `source .venv/bin/activate` |
|                    | Virtual env verlaten  | `deactivate`                |
| **Flatpak**        | Zoek app              | `flatpak search <app>`      |
|                    | Installeer app        | `flatpak install <app>`     |
|                    | Verwijder app         | `flatpak uninstall <app>`   |
| **Snap**           | Zoek app              | `snap search <app>`         |
|                    | Installeer app        | `sudo snap install <app>`   |
|                    | Verwijder app         | `sudo snap remove <app>`    |
| **Broncode**       | Configureer           | `./configure`               |
|                    | Compileer             | `make`                      |
|                    | Installeer            | `sudo make install`         |

## Package management EL

### RPM

| Commando                     | Gebruik                                    |
| ---------------------------- | ------------------------------------------ |
| `rpm -qa`                    | Toon alle geïnstalleerde pakketten         |
| `rpm -q <pakket>`            | Controleer of pakket is geïnstalleerd      |
| `rpm -ql <pakket>`           | Toon bestanden van een pakket              |
| `sudo rpm -Uvh <pakket>.rpm` | Installeer of upgrade lokaal `.rpm`-pakket |
| `sudo rpm -e <pakket>`       | Verwijder pakket                           |

### DNF

| Commando                        | Gebruik                               |
| ------------------------------- | ------------------------------------- |
| dnf list                        | Toon alle pakketten                   |
| dnf list --installed            | Toon enkel geïnstalleerde pakketten   |
| dnf list --available            | Toon pakketten die je kan installeren |
| dnf search <term>               | Zoeken in pakketten en beschrijvingen |
| dnf info <pakket>               | Detailinfo over pakket                |
| sudo dnf install <pakket>       | Installeer pakket met dependencies    |
| sudo dnf upgrade                | Update alle pakketten                 |
| sudo dnf remove <pakket>        | Verwijder pakket en afhankelijkheden  |
| dnf provides <bestand>          | Vind pakket dat een bestand levert    |
| sudo dnf groupinstall "<groep>" | Installeer softwaregroep              |
| dnf repolist                    | Toon actieve repositories             |
| dnf repoinfo <repo>             | Toon info van specifieke repo         |

### Repositories & Configuratie

| Commando / Bestand       | Gebruik                     |
| ------------------------ | --------------------------- |
| /etc/dnf/dnf.conf        | Hoofdconfiguratie DNF       |
| /etc/yum.repos.d/\*.repo | Repo-configuratiebestanden  |
| --enablerepo=<repo>      | Tijdelijk repo activeren    |
| --disablerepo=<repo>     | Tijdelijk repo uitschakelen |

### Cachebeheer

| Commando           | Gebruik             |
| ------------------ | ------------------- |
| sudo dnf clean all | Wis volledige cache |
| /var/cache/dnf     | Cache-locatie       |

## Package management Debian

### dpkg

| Commando          | Gebruik                                           |
| ----------------- | ------------------------------------------------- |
| `dpkg -l`         | Toon alle geïnstalleerde pakketten                |
| `dpkg -l pakket`  | Toon info over één pakket                         |
| `dpkg -S bestand` | Zoek welk pakket een bepaald bestand installeerde |
| `dpkg -L pakket`  | Toon alle bestanden die bij een pakket horen      |

### apt

| Commando                 | Gebruik                                |
| ------------------------ | -------------------------------------- |
| `apt-get update`         | Update pakketlijsten                   |
| `apt-get upgrade`        | Upgrade alle pakketten                 |
| `apt-get install pakket` | Installeer pakket(ten)                 |
| `apt-get remove pakket`  | Verwijder pakket zonder config         |
| `apt-get purge pakket`   | Verwijder pakket incl. config          |
| `apt-get autoremove`     | Verwijder ongebruikte afhankelijkheden |
| `apt-get clean`          | Leeg download-cache                    |
| `apt-cache search term`  | Zoek naar pakketten                    |
| `apt update`             | Nieuwe lijst met pakketten ophalen     |
| `apt upgrade`            | Upgrade pakketten (Debian)             |
| `apt safe-upgrade`       | Veilige upgrade (Ubuntu/Mint)          |
| `apt install pakket`     | Installeer pakket via apt              |
| `apt search term`        | Zoek naar pakketten                    |
| `apt remove pakket`      | Verwijder pakket                       |
| `apt purge pakket`       | Verwijder pakket plus configuratie     |
