# Scripting 102

## Loops

| Concept            | Beschrijving                                        |
| ------------------ | --------------------------------------------------- |
| `test`             | Controleert condities (exitstatus bepaalt waarheid) |
| `[ ]`              | Test met spaties, POSIX-compatibel                  |
| `[[ ]]`            | Bash-specifiek, krachtiger maar niet portable       |
| `if / elif / else` | Beslissingsstructuur                                |
| `for`              | Iteratie over lijsten, reeksen, bestanden           |
| `while`            | Voert uit zolang conditie waar is                   |
| `until`            | Voert uit tot conditie waar is                      |
| `&&`, `\|\|`       | Logische AND / OR in Bash                           |

## Speciale variabelen

| Concept           | Beschrijving                     |
| ----------------- | -------------------------------- |
| `${1}`, `${2}`, … | Positional parameters            |
| `${0}`            | Scriptnaam                       |
| `$#`              | Aantal parameters                |
| `$@` / `$*`       | Alle parameters (lijst / string) |
| `$?`              | Exitstatus laatste commando      |
| `$$`              | PID van script                   |

## Positionele Parameters

| Concept        | Beschrijving                           |
| -------------- | -------------------------------------- |
| `shift`        | Verwijder eerste parameter             |
| `read`         | Lees invoer (van gebruiker of bestand) |
| `source` / `.` | Laad configuratiebestand               |
| `getopts`      | Parse korte opties (`-a`, `-f`)        |
| `shopt`        | Shell-instellingen beheren             |
