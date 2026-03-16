# Scripting 103

## Vagrant

| Commando                                          | Betekenis                             |
| ------------------------------------------------- | ------------------------------------- |
| `vagrant up`                                      | Maak/Start VM(s)                      |
| `vagrant up <vmname>`                             | Maak/Start VM(s)                      |
| `vagrant halt`                                    | Shutdown                              |
| `vagrant suspend`                                 | Slaapstand                            |
| `vagrant resume`                                  | Terug uit slaap                       |
| `vagrant reload`                                  | Reboot + config opnieuw toepassen     |
| `vagrant destroy`                                 | VM verwijderen                        |
| `vagrant status`                                  | Status project                        |
| `vagrant global-status`                           | Alle Vagrant-VM’s op systeem          |
| `vagrant ssh <vmname>`                            | SSH naar VM                           |
| `vagrant provision <vmname>`                      | Provisioning script opnieuw uitvoeren |
| `Vagrantfile`, `vagrant-hosts.yml`                | Instellingen                          |
| `box add`, `box list`, `box remove`, `box update` | Boxbeheer                             |
| `curl localhost` of browser via host-only IP      | Apache test                           |
