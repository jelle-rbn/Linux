# Webserver

## Apache on Debian

| **Commando**                           | **Gebruik**                                           |
| -------------------------------------- | ----------------------------------------------------- |
| `aptitude install apache2`             | Installeren van de Apache webserver                   |
| `dpkg -l \| grep apache`               | Controleren welke Apache-pakketten zijn geïnstalleerd |
| `ls -l /var/www`                       | Controleren of DocumentRoot bestaat                   |
| `a2ensite <sitenaam>`                  | Virtuele host activeren                               |
| `a2dissite <sitenaam>`                 | Virtuele host deactiveren                             |
| `a2enmod ssl`                          | SSL-module inschakelen                                |
| `service apache2 reload`               | Configuratie herladen zonder stoppen                  |
| `service apache2 restart`              | Apache volledig herstarten                            |
| `htpasswd -c <file> <user>`            | Nieuwe .htpasswd aanmaken met eerste gebruiker        |
| `htpasswd <file> <user>`               | Extra gebruiker toevoegen aan .htpasswd               |
| `wget <url>`                           | Website testen vanaf CLI                              |
| `grep ^Listen /etc/apache2/ports.conf` | Controleren op welke poorten Apache luistert          |
| `mkdir /var/www/<site>`                | Aanmaken DocumentRoot voor een website                |
| `openssl req -new -x509 ...`           | Aanmaken self-signed SSL-certificaat                  |

## Apache on RHEL/CentOS

| Commando                                                             | Gebruik                                |
| -------------------------------------------------------------------- | -------------------------------------- |
| `rpm -q httpd`                                                       | Controleren of Apache geïnstalleerd is |
| `yum install httpd`                                                  | Installeren van Apache                 |
| `service httpd start`                                                | Apache starten                         |
| `service httpd status`                                               | Status opvragen                        |
| `ps -C httpd`                                                        | Lopende httpd-processen tonen          |
| `echo ServerName <naam> >> /etc/httpd/conf/httpd.conf`               | FQDN-error oplossen                    |
| `wget <url>`                                                         | Testen van webserver output            |
| `grep ^DocumentRoot /etc/httpd/conf/httpd.conf`                      | DocumentRoot opzoeken                  |
| `semanage port -m -t http_port_t -p tcp <poort>`                     | SELinux poort toestaan                 |
| `service httpd restart`                                              | Apache herstarten                      |
| `service httpd reload`                                               | Configuratie herladen                  |
| `iptables -I INPUT -p tcp --dport <poort> -j ACCEPT`                 | Firewallpoort openen                   |
| `service iptables save`                                              | Firewallregels opslaan                 |
| `htpasswd -c /var/www/.htpasswd <user>`                              | Nieuw .htpasswd bestand + user         |
| `htpasswd /var/www/.htpasswd <user>`                                 | Extra gebruiker toevoegen              |
| `openssl genrsa -out ca.key 2048`                                    | Private key genereren                  |
| `openssl req -new -key ca.key -out ca.csr`                           | CSR genereren                          |
| `openssl x509 -req -days 365 -in ca.csr -signkey ca.key -out ca.crt` | Zelf-gesigneerd certificaat maken      |
| `service apache2 restart`                                            | Apache herstarten (Debian/Ubuntu)      |
| `grep ^Listen /etc/httpd/conf/httpd.conf`                            | Luisterpoorten tonen                   |
| `NameVirtualHost *:80`                                               | Named virtual host activeren           |

## mySQL / MariaDB

### CLI

- Inloggen als root (wachtwoord wordt gevraagd):

  ```bash
  mysql -u root -p
  ```

- Inloggen als root met wachtwoord `sekrit`
  _(geen spatie tussen `-p` en wachtwoord)_:

  ```bash
  mysql -u root -psekrit
  ```

- Inloggen als gebruiker op een andere host, en database selecteren:

  ```bash
  mysql -h host -u user -p mydb
  ```

- Root-wachtwoord instellen (na installatie):

  ```bash
  mysqladmin password "mijn_nieuw_wachtwoord"
  ```

### Basisqueries

Voor systeembeheer meestal inloggen in de mysql-database
(`mysql -uroot -p mysql`).
Elke query eindigt met `;`.

| Taak                       | Query                                        |
| -------------------------- | -------------------------------------------- |
| Databases tonen            | `SHOW DATABASES;`                            |
| Actieve database wijzigen  | `USE dbname;`                                |
| Overschakelen naar `mysql` | `USE mysql;`                                 |
| Tabellen tonen             | `SHOW TABLES;`                               |
| Tabelstructuur tonen       | `DESCRIBE tablename;`                        |
| Users tonen                | `SELECT user,host,password FROM mysql.user;` |
| Rechten tonen              | `SELECT host,db,user FROM mysql.db;`         |
| Afsluiten                  | `exit` of `Ctrl-D`                           |

### Secure installation (niet-interactief)

De typische `mysql_secure_installation` is interactief en daarmee minder geschikt voor geautomatiseerde setups.
Onderstaande snippets voeren dezelfde taken uit: root-wachtwoord instellen, testdatabase en anonieme users verwijderen.

### Root-wachtwoord instellen (idempotent)

Stelt enkel een wachtwoord in als er nog geen bestaat:

```bash
readonly mariadb_root_password=fogMeHud8

if mysqladmin -u root status > /dev/null 2>&1; then
 mysqladmin password "${mariadb_root_password}" > /dev/null 2>&1
 printf "database root password set\n"
else
 printf "skipping database root password: already set\n"
fi
```

### Testdatabase en anonieme users verwijderen

```
mysql --user=root --password="${mariadb_root_password}" mysql <<_EOF_
DELETE FROM user WHERE User='';
DELETE FROM user WHERE User='root' AND host NOT IN ('localhost', '127.0.0.1', '::1');
DROP DATABASE IF EXISTS test;
DELETE FROM db WHERE db='test' OR db='test\\_%';
FLUSH PRIVILEGES;
_EOF_
```

### Nieuwe database en user aanmaken

Maakt een database en user aan (bestaande worden eerst verwijderd):

```bash
readonly db_user=myuser
readonly db_name=mydb
readonly db_password=TicJart2

mysql --user=root --password="${mariadb_root_password}" <<_EOF_
DROP USER IF EXISTS ${db_user};
DROP DATABASE IF EXISTS ${db_name};
CREATE DATABASE ${db_name};
GRANT ALL ON ${db_name}.* TO '${db_user}'@'%' IDENTIFIED BY PASSWORD('${db_password}');
FLUSH PRIVILEGES;
_EOF_
```

### Backup & Restore

Voorbeeld: database `drupal`.

**- Backup**

```bash
mysqldump -u root -p drupal > drupal_backup.sql
```

**- Restore**

- Controleren of de database bestaat
- Importeren:

```bash
mysql -u root -p drupal < drupal_backup.sql
```
