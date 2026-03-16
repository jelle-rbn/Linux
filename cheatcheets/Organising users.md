# Organising users

## List of files

| First character | File type                  |
| :-------------- | :------------------------- |
| -               | normal file                |
| d               | directory                  |
| l               | symoblic link              |
| p               | named pipe                 |
| b               | block device (hard disk)   |
| c               | character device (console) |
| s               | socket                     |

## Permissions

| Permission | On a file                  | On a directory                      |
| :--------- | :------------------------- | :---------------------------------- |
| Read       | read file contents (`cat`) | read directory contents (`ls`)      |
| Write      | change file contents       | create/delete files (`touch`, `rm`) |
| Execute    | execute the file           | enter the directory (`cd`)          |

| position | characters | function                          |
| :------- | :--------- | :-------------------------------- |
| 1        | -          | file type                         |
| 2-4      | rwx        | permissions for the _user owner_  |
| 5-7      | r-x        | permissions for the _group owner_ |
| 8-10     | r--        | permissions for _others_          |

### Setting permissions (symbolic notation)

Give permissions: +
Remove permissions: -

| Task                                              | Command                                 |
| :------------------------------------------------ | :-------------------------------------- |
| Give (+) user's owner (u) execute (x) permissions | `chmod u+x <file>`                      |
| Remove (-) group owner's (g) read (r) permission  | `chmod g-r <file>`                      |
| Remove (-) other's (o) read (r) permission        | `chmod o-r <file>`                      |
| Give (+) all (a) the write (w) permission         | `chmod a+w <file>` // `chmod +x <file>` |
| Set explicit permissions with `=`                 | `chmod u=rw <file>`                     |
| Combination of all the above                      | `chmod u=rw,g=rw,o=r`                   |

### Setting permissions (octal notation)

| Permission | Binary | Octal |
| :--------- | :----- | :---- |
| `---`      | 000    | 0     |
| `--x`      | 001    | 1     |
| `-w-`      | 010    | 2     |
| `-wx`      | 011    | 3     |
| `r--`      | 100    | 4     |
| `r-x`      | 101    | 5     |
| `rw-`      | 110    | 6     |
| `rwx`      | 111    | 7     |

**Print permissions of a file in octal or symbolic notation:**

```bash
[jelle@ubuntu:~]$ stat -c '%A %a' /etc/passwd
-rw-r--r-- 644
```

| Category            | Binary | Permission | Symbol    | Decimal |
| ------------------- | ------ | ---------- | --------- | ------- |
| **User (eigenaar)** | 100    | r          | read      | 4       |
|                     | 010    | w          | write     | 2       |
|                     | 001    | x          | excecute  | 1       |
| **Group**           | 100    | r          | read      | 4       |
|                     | 010    | w          | write     | 2       |
|                     | 001    | x          | uitvoeren | 1       |
| **Others**          | 100    | r          | read      | 4       |
|                     | 010    | w          | write     | 2       |
|                     | 001    | x          | uitvoeren | 1       |
| **Special bits**    | 100    | setuid     | u+s       | 4       |
|                     | 010    | setgid     | g+s       | 2       |
|                     | 001    | sticky     | +t        | 1       |

# Commands

## Standard file permissions

| Task                                                   | Command                |
| :----------------------------------------------------- | :--------------------- |
| Change group owner of a file                           | `chgrp <user> <file>`  |
| Change user owner of a file                            | `chown <user> <file>`  |
| Change both user owner and group owner                 | `chown <user>:<group>` |
| Change file persmissions in octal                      | `umask`                |
| -m option to set the mode                              | `mkdir -m 700 MyDir`   |
| Preserve permissions and time stamps from source files | `cp -p <file>`         |

## Advanced file permissions

| Task                                            | Command                  |
| :---------------------------------------------- | :----------------------- |
| Set / remove sticky bit                         | `chmod +t / -t <file>`   |
| Set / remove sticky bit in octal (first number) | `chmod 1775 <file>`      |
| Setgid bit on directory                         | `chmod g+s / g-s <file>` |
| Setgid bit on directory in octal (first number) | `chmod 2775 <file>`      |

## Introduction to users

| Task                                                                             | Command                        |
| :------------------------------------------------------------------------------- | :----------------------------- |
| Show your username                                                               | `whoami`                       |
| Give information about who is logged on the system                               | `who`                          |
| Show only the line pointing to your current session                              | `who am i`                     |
| Show who is logged on and what they are doing                                    | `w`                            |
| Show your user id, primary group id, and a list of the groups that you belong to | `id`                           |
| Allow a user to run a shell as another user                                      | `su`                           |
| Become another user and also get the target user's environment                   | `su - <username>`              |
| When no username is provided the command will assume root is the target          | `su -`                         |
| Become root without having to enter the root password (modern Linux systems)     | `sudo su -`                    |
| Fetches entries from specified databases                                         | `getent <database>`            |
| Edit the `/etc/sudoers` file (with superuser privileges)                         | `visudo /etc/sudoers`          |
| Add a user as new sudoer                                                         | `sudo adduser <username> sudo` |
| Retrieve log information                                                         | `journalctl`                   |

## User management

| Task                                                                            | Command                                               |
| :------------------------------------------------------------------------------ | :---------------------------------------------------- |
| Add a user (-m: create home dir, -s: set login shell, -c: comment field)        | `sudo useradd -m -s /bin/bash -c "Jelle Robyn" jelle` |
| Add a user with password                                                        | `useradd -m -p $(openssl passwd <password>) <user>`   |
| Set password for specified user                                                 | `sudo passwd <user>`                                  |
| Show file that contains some default user info                                  | `/sbin/useradd -D`                                    |
| Modifies the properties of a user                                               | `sudo usermod`                                        |
| Temporarily locks the account of a user                                         | `su usermod -L <user>`                                |
| Re-enable the locked account                                                    | `sudo usermod -U <user>`                              |
| Changes the shell for the specified user                                        | `sudo usermod -s /bin/<shell> <user>`                 |
| Display available shells                                                        | `cat /etc/shells`                                     |
| Change personal shell                                                           | `chsh -s /usr/bin/<shell>`                            |
| Create a home dir (requires setting owner and permissions with chmod and chown) | `sudo mkdir /home/<user>`                             |
|                                                                                 | `sudo chown <user>:<user> /home<user>`                |
|                                                                                 | `sudo chmod -R 700 /home/<user>`                      |
| Shows files that contain profile settings and default values for applications   | `ls -la /etc/skel`                                    |
| Delete the home dir together with user account                                  | `sudo userdel -r <user>`                              |

## User passwords

| Task                                                                                | Command                              |
| :---------------------------------------------------------------------------------- | :----------------------------------- |
| Change password                                                                     | `passwd`                             |
| Change user password as root                                                        | `passwd <user>`                      |
| Generates several distinct hashes for the same password (with salt)                 | `openssl passwd <password>`          |
| Generates several distinct hashes for the same password (chosen salt)               | `openssl passwd -salt 42 <password>` |
| Display file that contains default settings for user passwords                      | `grep PASS /etc/login.defs`          |
| Change settings for specified user                                                  | `chage -l <user>`                    |
| Shows the hashed password of the specified user, next command disables the password | `grep <user> /etc/shadow cut -c1-70` |
| Disable password for specified user                                                 | `usermod -L <user>`                  |
| Edit the /etc/passwd or /etc/shadow manually                                        | `vipw /etc/passwd`                   |

## Groups

| Task                                                 | Command                               |
| :--------------------------------------------------- | :------------------------------------ |
| Create a group                                       | `groupadd`                            |
| Show file with group memberships                     | `tail -5 /etc/group`                  |
| Show list of groups a user belongs to                | `groups`                              |
| Change group membership                              | `usermod -a -G <group> <user>`        |
| Remove user from every group                         | `usermod <user>`                      |
| Change group name                                    | `groupmod -n <new group> <old group>` |
| Permanently remove a group                           | `groupdel <group>`                    |
| Delegate control of group membership to another user | `gpasswd -A <user> <group>`           |
| Add a user to a group                                | `gpasswd -a <user> <group>`           |
| Show information about group administrators          | `/etc/gshadow`                        |
| Remove all group administrators from a group         | `gpasswd -A "" <group>`               |
