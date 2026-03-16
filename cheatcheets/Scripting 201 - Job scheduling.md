# Scripting 201 - Job scheduling

## Functions in shell scripts

| Commando / Constructie        | Functie                                  |
| ----------------------------- | ---------------------------------------- |
| `my_function() { ... }`       | Functie definiëren                       |
| `$1`, `$2`, …                 | Positional parameters binnen een functie |
| `$#`                          | Aantal argumenten                        |
| `$@`                          | Alle argumenten afzonderlijk             |
| `return N`                    | Exitstatus teruggeven (0-255)            |
| `local var=value`             | Variabele lokaal maken binnen functie    |
| `command_substitution=$(...)` | Uitvoer van een functie/command opslaan  |
| `getent passwd USER`          | Check of user bestaat (exitstatus)       |
| `shuf`                        | Regels willekeurig schudden              |
| `head -n`                     | Eerste n regels                          |
| `tr '\n' ' '`                 | Nieuwe lijnen vervangen door spaties     |

## More scripting

| Commando        | Gebruik / Beschrijving                     |
| --------------- | ------------------------------------------ |
| `eval`          | String uitvoeren als commando.             |
| `(( ))`         | Rekenkundige evaluatie / vergelijking.     |
| `let`           | Oudere reken-evaluatie, ondersteunt bases. |
| `case`          | Pattern-matching voor vertakkingen.        |
| `function name` | Een shellfunctie definiëren.               |
| `$1`, `$2`, …   | Positional parameters in functies.         |
| `read`          | Gebruikersinput inlezen.                   |
| `echo`          | Tekst of variabelen tonen.                 |

## Background jobs

| Commando  | Gebruik / Beschrijving                           |
| --------- | ------------------------------------------------ |
| `jobs`    | Toon actieve achtergrondjobs.                    |
| `jobs -p` | Toon enkel de PIDs van achtergrondjobs.          |
| `&`       | Start een proces onmiddellijk in de achtergrond. |
| `Ctrl-Z`  | Pauzeert proces (SIGSTOP).                       |
| `fg`      | Haal job naar de voorgrond.                      |
| `bg`      | Hervat gestopte job in achtergrond (SIGCONT).    |
| `ps`      | Procesinformatie tonen (bv. met PIDs van jobs).  |

## Scheduling

| Commando / File                      | Functie / Gebruik                                    |
| ------------------------------------ | ---------------------------------------------------- |
| `at <tijd>`                          | Eenmalige taak plannen                               |
| `atq` / `at -l`                      | Geplande at-jobs bekijken                            |
| `atrm <id>`                          | Een at-job verwijderen                               |
| `/etc/at.allow` / `/etc/at.deny`     | Toegangscontrole voor at                             |
| `crontab -e`                         | Persoonlijke cronjobs bewerken                       |
| `crontab -l`                         | Cronjobs bekijken                                    |
| `crontab -r`                         | Persoonlijke cronjobs verwijderen                    |
| `/etc/crontab`                       | Systeemcronjobs                                      |
| `/etc/cron.*`                        | Scripts voor hourly/daily/weekly/monthly             |
| `/etc/cron.allow` / `/etc/cron.deny` | Toegangscontrole voor cron                           |
| `run-parts`                          | Voer alle scripts in een directory uit               |
| Anacron                              | Cron-alternatief voor systemen die niet 24/7 draaien |
