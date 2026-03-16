# Scripting 101

## I/O redirection

| Task                                                 | Command                                 |
| :--------------------------------------------------- | :-------------------------------------- |
| Prevent erasing of a file (noclobber)                | `set -o noclobber <file>`               |
| Enable erasing of a file                             | `set +o noclobber <file>`               |
| Overrule noclobber                                   | `>\| <file>`                            |
| stdout output to a file (file will be erased)        | `> <file>`                              |
| Append output to a file                              | `>> <file>`                             |
| stderr output to a file                              | `2> <file>`                             |
| Redirect both stdout and stderr to the same file     | `find / > allfiles_and_errors.txt 2>&1` |
| Put both stdout and stderr in one stream (to a file) | `&> <file>`                             |
| stdin to a file                                      | `< <file>`                              |

## Filters

| Task                                                                                              | Command                                               |
| :------------------------------------------------------------------------------------------------ | :---------------------------------------------------- |
| Display the contents of a file                                                                    | `cat <file>`                                          |
| cat between two pipes, repeating stdin on stdout                                                  | `cat <file> \| cat \| cat \| cat`                     |
| Prints the lines of a file in reverse order                                                       | `tac <file>`                                          |
| Prints the lines of a file in random order                                                        | `shuf <file>`                                         |
| Puts stdin on stdout and also into a file                                                         | `<cal> \| tee <file>`                                 |
| Display the first lines of a file (default = 10)                                                  | `head -<3> <file>`                                    |
| Display the last lines of a file (default = 10)                                                   | `tail -<3> <file>`                                    |
| Display lines starting from NUM                                                                   | `tail -n+<3> <file>`                                  |
| Display lines and stop at NUM                                                                     | `head -n-<3> <file>`                                  |
| Display the last lines of the specified file, and then wait for new lines to be added to the file | `sudo tail -f </var/log/httpd/access_log>`            |
| Select columns from files, using delimiter (-d), count of bytes (-b) and / or fields (-f)         | `cut -d: -f1,3 </etc/passwd> \| tail -4`              |
| Space as the delimiter (quote the space)                                                          | `cut -d' ' -f1 <file>`                                |
| Select only the characters specified in LIST (-c)                                                 | `cut -c2-7 /etc/passwd \| tail -4`                    |
| Combine two files line by line (-d specifies a character to separate the columns, default = tab)  | `paste -d',' <file1> <file2>`                         |
| Join two files on a common field (-t specifies the delimiter)                                     | `join -t, <file1> <file2>`                            |
| Default to an alphabetical sort                                                                   | `sort <file>`                                         |
| Remove duplicates from a sorted list                                                              | `sort <file> \| uniq`                                 |
| Count occurrences with the -c option                                                              | `sort <file> \| uniq -c`                              |
| Reformat text files to a specified width, preserving paragraphs and ensuring words are not split  | `fmt -w 35 <file>`                                    |
| Add line numbers to input text                                                                    | `nl <file>`                                           |
| Count words, lines and characters                                                                 | `wc <file>`                                           |
| Arrange the input in columns                                                                      | `column -t -s: <file>`                                |
| Compare streams or files                                                                          | `comm <file1> <file2>`                                |
| Compare streams or files, do not display column 1 and 2 (-12)                                     | `comm -12 <file1> <file2>`                            |
| Filter lines of text containing (or not containing) a certain text pattern                        | `grep <text> <file>`                                  |
| Filter lines of text in a case insensitive way                                                    | `grep -i <text> <file>`                               |
| Outputs lines not matching the string                                                             | `grep -v <text> <file>`                               |
| One line after the result is also displayed                                                       | `grep -A1 <text> <file>`                              |
| One line before the result is also displayed                                                      | `grep -B1 <text> <file>`                              |
| One line before and one after are also displayed                                                  | `grep -C1 <text> <file>`                              |
| Translate characters on single characters                                                         | `cat <file> \| tr 'e' 'E'`                            |
| Translate all letters to uppercase by defining two ranges                                         | `cat <file> \| tr 'a-z' 'A-Z'`                        |
| Translate all newlines to spaces                                                                  | `cat <file> \| tr '\n' ' '`                           |
| Squeeze multiple occurrences of a character to one                                                | `cat <file> \| tr -s ' '`                             |
| Translate to 'encrypt' texts with rot13                                                           | `cat <file> \| tr 'a-z' 'nopqrstuvwxyzabcdefghijklm'` |
| Delete characters                                                                                 | `cat <file> \| tr -d e`                               |
| Delete empty lines (`^$` = empty line)                                                            | `sed '/^$/d'`                                         |
| Replace or substitute a string (replaces the first occurrence)                                    | `sed 's/5/42/' <file>`                                |
| Replace or substitute a string (replaces the nth occurrence)                                      | `sed 's/5/42/n' <file>`                               |
| Replace all the occurances                                                                        | `sed 's/5/42/g' <file>`                               |
| Remove lines from a stream matching the specified regular expression                              | `cat <file> \| sed '/<text>/d'`                       |
| Display the contents of a file or a command output one page at a time                             | `less <file>`                                         |

| Task                                                               | Command                                |
| :----------------------------------------------------------------- | :------------------------------------- |
| How many users are logged on to the system                         | `who \| wc -l`                         |
| Display a sorted list of logged on users                           | `who \| cut -d' ' -f1 \| sort`         |
| Display a sorted list of logged on users, but every user only once | `who \| cut -d' ' -f1 \| sort \| uniq` |
| Display a list of all user accounts on this computer               | `grep bash /etc/passwd \| cut -d: -f1` |
| Display only IPv4 addresses of this computer                       | `ip -br a \| awk '{print $3}'`         |

## Regular Expressions

| Task | Command |
| :--- | :------ |
|      | ``      |
|      | ``      |
