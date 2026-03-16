# DNS server

## Introduction to DNS

| **Commando**                     | **Gebruik**                                             |
| -------------------------------- | ------------------------------------------------------- |
| `getent ahosts <naam>`           | Basis DNS-lookup zonder extra tools                     |
| `host <naam>`                    | Simpele lookup (A, AAAA, MX, reverse)                   |
| `host <naam> <dns-server>`       | Vraag aan specifieke DNS-server                         |
| `nslookup <naam>`                | Klassieke DNS-tool met eenvoudige output                |
| `nslookup <naam> <dns-server>`   | Vraag aan externe DNS-server                            |
| `nslookup`                       | Interactieve modus                                      |
| `dig <naam>`                     | Zeer uitgebreide DNS-query, ideaal voor troubleshooting |
| `dig +short <naam>`              | Korte output                                            |
| `dig @<server> <naam>`           | Query bij specifieke nameserver                         |
| `dig <TYPE> <naam>`              | Vraag specifieke recordtypes op (A/AAAA/MX/NS)          |
| `dig -x <IP>`                    | Reverse lookup                                          |
| `dig ANY <domein>`               | Alle beschikbare DNS-records opvragen                   |
| `dig AXFR <zone> @server`        | Zone transfer (meestal geblokkeerd)                     |
| `resolvectl dns <link> <server>` | DNS-server instellen (systemd-resolved)                 |

## The BIND DNS server

| Commando                        | Gebruik                                        |
| ------------------------------- | ---------------------------------------------- |
| `systemctl status named`        | DNS-service controleren                        |
| `systemctl restart named`       | Herstart BIND                                  |
| `ss -tlnp \| grep named`        | Controleren op luisterpoorten                  |
| `named-checkconf`               | Controle van `named.conf`                      |
| `named-checkzone ZONE FILE`     | Zonefilevalidatie                              |
| `journalctl -flu named.service` | Live logs                                      |
| `rndc querylog on/off`          | Query logging toggelen                         |
| `dig <naam>`                    | DNS-query uitvoeren                            |
| `dig @server AXFR zone`         | Zone transfer testen                           |
| `nslookup`                      | Alternatieve DNS-client (handige SOA-weergave) |

## BIND - Troubleshooting Commands

| Commando                        | Gebruik                      |
| ------------------------------- | ---------------------------- |
| `systemctl status named`        | Status van BIND controleren  |
| `ss -tlnp \| grep named`        | Luisterende poorten bekijken |
| `named-checkconf`               | Configuratie valideren       |
| `named-checkzone <zone> <file>` | Zonefile valideren           |
| `journalctl -flu named.service` | Live logging volgen          |
| `rndc querylog on/off`          | Query logging togglen        |

## Forward lookup zone - example zone file

        ;; Zone file for example.com
        $ORIGIN example.com.
        $TTL 1W

        @ IN SOA ns1.example.com. hostmaster.example.com. (
                24061601  ; Serial
                1D        ; Refresh time
                1H        ; Retry time
                1W        ; Expiry time
                1D )      ; Negative cache TTL

        ; Name servers

            IN  NS     ns1
            IN  NS     ns2

        ; Mail server

            IN  MX     10 srv002

        ; Hosts

        ns1    IN  A      192.0.2.1
        ns2    IN  A      192.0.2.2

        srv001 IN  A      192.0.2.10
        @      IN  A      192.0.2.10
        www    IN  CNAME  srv001

        srv002 IN  A      192.0.2.20
        smtp   IN  CNAME  srv002
        imap   IN  CNAME  srv002

## names.config -> zone definition forward lookup

    zone "example.com" IN {
        type primary;
        file "example.com";
    };

## Reverse lookup zone - example zone file

        ;; Zone file for reverse lookup zone 2.0.192.in-addr.arpa.
        $ORIGIN 2.0.192.in-addr.arpa.
        $TTL 1W

        @ IN SOA ns1.example.com. hostmaster.example.com. (
                24061601  ; Serial
                1D        ; Refresh time
                1H        ; Retry time
                1W        ; Expiry time
                1D )      ; Negative cache TTL

        ; Name servers

            IN  NS     ns1.example.com.
            IN  NS     ns2.example.com.

        ; Reverse lookup records

        1    IN  PTR    ns1.example.com.
        2    IN  PTR    ns2.example.com.
        10   IN  PTR    srv001.example.com.
        20   IN  PTR    srv002.example.com.

## names.config -> zone definition reverse lookup

    zone "2.0.192.in-addr.arpa" IN {
        type master;
        file "2.0.192.in-addr.arpa";
    };
