# Storage management

## Disk Devices

### Device listing & identificatie

| Commando                  | Definitie                                        |
| ------------------------- | ------------------------------------------------ |
| `lsblk`                   | Toon alle block devices in boomstructuur.        |
| `lsblk --nvme`            | Toon alleen NVMe-apparaten.                      |
| `ls -l /dev/sd*`          | Lijst SCSI/SATA/USB disks en partities.          |
| `fdisk -l`                | Toon alle gevonden disks + partities.            |
| `fdisk -l <device>`       | Detailoverzicht van specifiek device.            |
| `dmesg \| grep <pattern>` | Zoek kernel-berichten over diskdetectie.         |
| `cat /proc/scsi/scsi`     | Ruwe SCSI-structuur van gedetecteerde apparaten. |
| `lshw -class disk`        | Toon detailinfo over alle disks.                 |
| `lshw -class volume`      | Toon info over volumes (partities, LVM…).        |
| `lsscsi`                  | Toon SCSI/SATA/USB disks in SCSI-emulatie.       |
| `lsscsi -c`               | Zelfde als `lsscsi` maar compacter.              |

### Wipen / testen

| Commando                           | Definitie                                                           |
| ---------------------------------- | ------------------------------------------------------------------- |
| `sudo badblocks -ws <device>`      | Schrijftest + meerdere passes: detecteert defects, _wist volledig_. |
| `sudo dd if=/dev/zero of=<device>` | Overschrijft hele disk met nullen (1 pass).                         |

### Hardware-parameters (ATA/SATA/SCSI)

| Commando                  | Definitie                                       |
| ------------------------- | ----------------------------------------------- |
| `sudo hdparm <device>`    | Basisinfo over een ATA/SATA-disk.               |
| `sudo hdparm -i <device>` | Legacy-info over diskidentificatie.             |
| `sudo hdparm -I <device>` | Gedetailleerde ATA-/SATA-capaciteiten.          |
| `sudo sdparm <device>`    | Toon/aanpasbare parameters voor SCSI/SAS-disks. |

### SMART monitoring

| Commando                    | Definitie                                               |
| --------------------------- | ------------------------------------------------------- |
| `sudo smartctl --scan`      | Zoek alle SMART-compatibele disks.                      |
| `sudo smartctl -a <device>` | Volledige SMART-info: gezondheid, fouten, statistieken. |

## Disk partitions

### Ontdekken van partities

| Commando               | Definitie                                       |
| ---------------------- | ----------------------------------------------- |
| `fdisk -l`             | Toon alle gedetecteerde disks en hun partities. |
| `fdisk -l <device>`    | Detailoverzicht van één specifieke disk.        |
| `cat /proc/partitions` | Toon major/minor nummers + blocks per device.   |
| `cat /proc/devices`    | Koppel drivers aan major-nummers.               |

### Werken met fdisk

| Commando         | Definitie                           |
| ---------------- | ----------------------------------- |
| `fdisk <device>` | Start de fdisk-tool op een disk.    |
| `p` _(in fdisk)_ | Print partitie-tabel.               |
| `n` _(in fdisk)_ | Nieuwe partitie aanmaken.           |
| `d` _(in fdisk)_ | Partitie verwijderen.               |
| `w` _(in fdisk)_ | Wijzigingen wegschrijven naar disk. |
| `q` _(in fdisk)_ | Afsluiten zonder opslaan.           |

### Alternatieve partitionerings-tools

| Commando                                        | Definitie                                  |
| ----------------------------------------------- | ------------------------------------------ |
| `parted <device>`                               | Start GNU parted, geschikt voor GPT & MBR. |
| `cfdisk <device>`                               | Ncurses-gebaseerde partitioneringstool.    |
| `sfdisk -d <device>`                            | Dump alle partitie-informatie als script.  |
| `sfdisk -d <device_src> \| sfdisk <device_dst>` | Kopieer partitie-tabel tussen disks.       |
| `gparted`                                       | Grafische partitionerings-tool.            |

### MBR & backuppen

| Commando                                      | Definitie                                       |
| --------------------------------------------- | ----------------------------------------------- |
| `dd if=<device> of=<filename> bs=512 count=1` | Backup MBR van disk.                            |
| `dd if=/dev/zero of=<device> bs=512 count=1`  | Vernietig MBR (verwijder partities).            |
| `dd if=/dev/zero of=<device>`                 | Hele disk overschrijven (wipe).                 |
| `partprobe`                                   | Kernel dwingen partitie-tabel opnieuw te lezen. |

### Werken met parted

| Commando                       | Definitie                                  |
| ------------------------------ | ------------------------------------------ |
| `parted <device>`              | Start parted op een disk.                  |
| `mklabel msdos`                | Nieuwe MBR-label aanmaken.                 |
| `mklabel gpt`                  | Nieuwe GPT-label aanmaken.                 |
| `mkpart primary <start> <end>` | Nieuwe primary partitie creëren.           |
| `print`                        | Toon huidige partities.                    |
| `quit`                         | Afsluiten.                                 |
| `help`                         | Toon beschikbare opdrachten.               |
| `help <command>`               | Toon helptekst over een bepaalde opdracht. |

### GPT-specifiek

| Commando                      | Definitie                  |
| ----------------------------- | -------------------------- |
| `parted <device> mklabel gpt` | Nieuwe GPT-tabel aanmaken. |
| `parted <device> print`       | GPT-partities bekijken.    |

## File systems

### Info over filesystems

| Commando                  | Definitie                                               |
| ------------------------- | ------------------------------------------------------- |
| `man fs`                  | Toon de manualpagina over filesystems.                  |
| `cat /proc/filesystems`   | Toon alle door de kernel ondersteunde filesystems.      |
| `cat /etc/filesystems`    | Toon lijst van bestanden die autodetectie ondersteunen. |
| `mount \| grep <pattern>` | Toon gemounte filesystems gefilterd op patroon.         |
| `df -h`                   | Toon diskgebruik en gemounte filesystems.               |

### Filesystem aanmaken (formatteren)

| Commando                  | Definitie                                                   |
| ------------------------- | ----------------------------------------------------------- |
| `ls -lS /sbin/mk*`        | Toon alle mk\* filesystem-binaries.                         |
| `mkfs <device>`           | Algemene mkfs-wrapper; bepaalt filesystem automatisch.      |
| `mkfs.ext2 <device>`      | Maak ext2-bestandssysteem.                                  |
| `mkfs.ext3 <device>`      | Maak ext3-bestandssysteem.                                  |
| `mkfs.ext4 <device>`      | Maak ext4-bestandssysteem.                                  |
| `mke2fs <device>`         | Maak ext2/ext3/ext4 filesystem (afhankelijk van opties).    |
| `mke2fs -t ext3 <device>` | ext3-formattering.                                          |
| `mke2fs -t ext4 <device>` | ext4-formattering.                                          |
| `mkfs.vfat <device>`      | Format FAT12/16/32 filesystem.                              |
| `mkfs.msdos <device>`     | Alias voor mkfs.vfat/msdos-varianten.                       |
| `mkdosfs <device>`        | Format MS-DOS filesystem.                                   |
| `mkfs.cramfs <device>`    | Maak cramfs filesystem.                                     |
| `mkswap <device>`         | Maak swapruimte op een device.                              |
| `mkinitrd`                | Maak initramfs/ramdisk (nodig bij wijzigingen aan root-FS). |

### Filesystem tuning

| Commando                          | Definitie                                           |
| --------------------------------- | --------------------------------------------------- |
| `tune2fs -l <device>`             | Toon parameters van ext2/ext3/ext4 filesystem.      |
| `tune2fs -m<percentage> <device>` | Pas percentage gereserveerde blokken voor root aan. |
| `tune2fs -j <device>`             | Zet ext2 om naar ext3 (voeg journaling toe).        |

### Filesystem checking (fsck)

| Commando             | Definitie                                    |
| -------------------- | -------------------------------------------- |
| `ls /sbin/*fsck*`    | Toon beschikbare fsck-varianten.             |
| `fsck <device>`      | Frontend check voor elk filesystemtype.      |
| `fsck -p <device>`   | “Preen” mode – automatiseer reparaties.      |
| `e2fsck <device>`    | Controleer ext2/ext3/ext4 filesystem.        |
| `e2fsck -p <device>` | Automatische reparatie voor ext Filesystems. |

### Filesystem mounting (relevant voor detectie)

| Commando                                 | Definitie                           |
| ---------------------------------------- | ----------------------------------- |
| `mount <device> <directory>`             | Mount filesystem op directory.      |
| `mount -t <fstype> <device> <directory>` | Mount met expliciet filesystemtype. |
| `umount <device>`                        | Unmount filesystem.                 |
| `umount <directory>`                     | Unmount via mountpunt.              |

## Mounting

### Mountpoints & lokale filesystems

| Commando                                       | Definitie                                          |
| ---------------------------------------------- | -------------------------------------------------- |
| `sudo mkdir <directory>`                       | Maak een directory om als mountpoint te gebruiken. |
| `sudo mount -t <fstype> <device> <mountpoint>` | Mount een filesystem met expliciet type.           |
| `sudo mount <device> <mountpoint>`             | Mount automatisch (fstype autodetect).             |
| `sudo umount <mountpoint>`                     | Unmount een filesystem.                            |
| `cat /etc/filesystems`                         | Lijst van filesystems die mount moet proberen.     |
| `cat /proc/filesystems`                        | Lijst van kernel-ondersteunde filesystems.         |

### Mounts weergeven

| Commando                    | Definitie                                     |
| --------------------------- | --------------------------------------------- |
| `mount`                     | Toon alle gemounte filesystems (legacy).      |
| `mount \| grep <pattern>`   | Zoek specifieke mounts.                       |
| `findmnt`                   | Moderne, gestructureerde lijst van mounts.    |
| `findmnt --real`            | Toon enkel “echte” filesystems (geen pseudo). |
| `findmnt --fstab`           | Toon enkel filesystems uit `/etc/fstab`.      |
| `findmnt --json`            | Toon output in JSON.                          |
| `findmnt --pairs`           | Toon key=value-paren.                         |
| `findmnt --df`              | Output vergelijkbaar met `df`.                |
| `cat /proc/mounts`          | Kernelweergave van mounts.                    |
| `cat /proc/self/mountinfo`  | Gedetailleerde mountinformatie.               |
| `cat /proc/self/mountstats` | Statistieken van filesystems.                 |

### Ruimte, gebruik & schijfstructuur

| Commando                               | Definitie                                        |
| -------------------------------------- | ------------------------------------------------ |
| `df`                                   | Ruimtegebruik van gemounte filesystems.          |
| `df -h`                                | Human-readable schijfinformatie.                 |
| `du -sh <directory>`                   | Toon totale grootte van directory of filesystem. |
| `dmesg \| grep <device>`               | Kernel-herkenning van nieuwe disks.              |
| `sudo parted <device>`                 | Start partitionering.                            |
| `mklabel <label>`                      | (parted) Maak partition table (bv. msdos).       |
| `mkpart <type> <fstype> <start> <end>` | (parted) Maak nieuwe partitie.                   |
| `sudo mkfs.<fstype> <device>`          | Maak een filesystem op een partitie.             |

### Automatische mounts (fstab)

| Commando                                      | Definitie                            |
| --------------------------------------------- | ------------------------------------ |
| `cat /etc/fstab`                              | Toon automatische mountconfiguratie. |
| `<device> <mountpoint> <fstype> defaults 0 0` | Typische fstab-regel.                |
| `sudo mount <mountpoint>`                     | Mount op basis van fstab-regel.      |

### Mount-opties (beveiliging & restricties)

| Commando                                     | Definitie                        |
| -------------------------------------------- | -------------------------------- |
| `sudo mount -o ro <device> <mountpoint>`     | Read-only mount.                 |
| `sudo mount -o noexec <device> <mountpoint>` | Voorkom uitvoeren van bestanden. |
| `sudo mount -o nosuid <device> <mountpoint>` | Negeer SUID op gemounte files.   |
| `sudo mount -o noacl <device> <mountpoint>`  | Schakel ACL-ondersteuning uit.   |

### Remote filesystems (CIFS/SMB & NFS)

| Commando                                                            | Definitie                          |
| ------------------------------------------------------------------- | ---------------------------------- |
| `sudo mount -t cifs -o user=<user> //<server>/<share> <mountpoint>` | Mount Windows/Samba-share.         |
| `sudo mount -t nfs <server>:<directory> <mountpoint>`               | Mount NFS-share via hostname.      |
| `sudo mount -t nfs <ip>:<directory> <mountpoint>`                   | Mount NFS-share via IP.            |
| `bg`                                                                | NFS: retry in achtergrond.         |
| `fg`                                                                | NFS: retry op voorgrond (default). |
| `soft`                                                              | Stop na X pogingen.                |
| `hard`                                                              | Blijf proberen (default).          |
| `retrans=<X>`                                                       | Aantal hertransmissies.            |
| `tcp`                                                               | Forceer TCP (default).             |
| `udp`                                                               | Forceer UDP (niet ondersteund).    |

## Introduction to UUID's

### UUID’s opvragen & filesysteminformatie

| Commando                                | Definitie                                                       |
| --------------------------------------- | --------------------------------------------------------------- |
| `lsblk -f`                              | Toon block devices met filesystemtype, label, UUID, mountpoint. |
| `sudo tune2fs -l <device> \| grep UUID` | Toon de UUID van een ext2/3/4 filesystem.                       |
| `uuid`                                  | Genereer een nieuwe UUID.                                       |
| `sudo dnf install uuid`                 | Installeer het `uuid` commando (RHEL/Alma/Fedora).              |
| `sudo apt install uuid`                 | Installeer het `uuid` commando (Debian/Ubuntu).                 |
| `man uuid`                              | Bekijk handleiding over UUID-generatie.                         |

### UUID’s gebruiken in /etc/fstab

| Commando                  | Definitie                                          |
| ------------------------- | -------------------------------------------------- |
| `grep UUID /etc/fstab`    | Controleer of UUID’s gebruikt worden in fstab.     |
| `sudo mount <mountpoint>` | Mount filesystem volgens fstab-regel (incl. UUID). |
| `df -h \| grep <pattern>` | Bekijken of een UUID-gemount filesystem actief is. |

### Device-verandering testen

| Commando                   | Definitie                                                                               |
| -------------------------- | --------------------------------------------------------------------------------------- |
| `sudo tune2fs -l <device>` | Verifiëren dat een schijf dezelfde UUID behoudt na device-hernummering (bv. sdc → sdb). |
| `df -h \| grep <device>`   | Nakijken of de juiste device met UUID correct gemount is.                               |

### UUID’s bij boot (grub)

| Commando / Bestand                | Definitie                                                                                 |
| --------------------------------- | ----------------------------------------------------------------------------------------- |
| `root=UUID=<uuid>` in grub-config | Zorgt ervoor dat grub de root filesystem via UUID identificeert (stabieler dan /dev/sdx). |
