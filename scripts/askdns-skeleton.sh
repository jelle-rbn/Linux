#! /bin/bash
#
# askDNS 2025 - query a Dnsmasq based DNS server prepared with the companion
# script dns.sh. Furthermore, it allows to populate the DNS zone it with
# additional entries using scp/ssh.
#
# Author: <firstname.lastname@student.hogent.be>

#------------------------------------------------------------------------------
# Bash settings
#------------------------------------------------------------------------------

# stop the script on non-existing variables, etc.

#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

# DNS configuration
dnsdomain="linux.prep"
dnsprefix="10.22.33"
dnsip="192.168.76.44"
rrfile=/tmp/resrecfile


#------------------------------------------------------------------------------
# Functions provided for you
#------------------------------------------------------------------------------

# Usage: install_ssh_privkey
#   Installs private SSH key that allows backdoor access to the DNS server.
# WARNING: DO NOT CHANGE THIS FUNCTION!
install_ssh_privkey() {
  local sshuser=$( whoami )
  local keyfile="/home/${sshuser}/.ssh/id_ecdsa"

    cat > "${keyfile}" << << _EOF_
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAaAAAABNlY2RzYS
1zaGEyLW5pc3RwMjU2AAAACG5pc3RwMjU2AAAAQQRS+woCBUQaDY2BM51V0a2TawHNJaxW
HEM7+qIlx3hf5/FXn5WKGC6nC/+XEX0wYE2Kve2OCW2wbeIQXXai1UwaAAAAqFzOY1Rczm
NUAAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBFL7CgIFRBoNjYEz
nVXRrZNrAc0lrFYcQzv6oiXHeF/n8VeflYoYLqcL/5cRfTBgTYq97Y4JbbBt4hBddqLVTB
oAAAAhAI/TAXWex658WAP+HN2zxHrkAJImnpbnKaxfkV/bAtXRAAAAC3ZhZ3JhbnRAZG5z
AQIDBA==
-----END OPENSSH PRIVATE KEY-----
_EOF_

    chmod 600 "${keyfile}"
}

# Usage: read_nr_RRs
#   Reads the number of host-records defined on the DNS server
# WARNING: DO NOT CHANGE THIS FUNCTION!
read_nr_RRs() {
  install_ssh_privkey

  ssh -q -o StrictHostKeyChecking=no vagrant@${dnsip} \
    "grep -c host-record /var/dns/db.${dnsdomain}"
}

#------------------------------------------------------------------------------
# Implement the functions below yourself
#------------------------------------------------------------------------------

# Usage: check_package PACKAGE...
#   Check if the specified packages are installed and if not, install them
#   using this (RedHat or Debian based) distribution's package manager
check_package() {

  # Deterimine the package manager and set $packtool to the appropriate 
  # installation command
  local packtool=""

  if [ "${packtool}" == "" ] ; then
    echo "No package manager found, exiting" >&2 
    exit 1
  fi

  # Install all packages specified as arguments to this function using the
  # previously determined install command. Suppress all output.
  sudo "${packtool}" ...
}

# Usage: fancy_lookup FQDN
#   Print a newline, the date, and the result of a DNS lookup in an ASCII
#   depiction of a cow saying what the IP address associated with the specified
#   fully qualified domain name is.
#   Hint: cowsay
fancy_lookup() {
  local name="${1}"

  # Store today's date in this variable and print
  local today
  today=$( ... )
  printf '' # ... <- ${today}

  # combine nslookup and cowsay to print the lookup result
}

# Usage: short_lookup NAME
#   Print just the IP address associated with the specified NAME, in ASCII
#   art letters. 
#   Hint: figlet
short_lookup() {
  local name="${1}"

  dig # ... ?
}

# Usage: range_lookup LETTER
#   Download a list of first names, search the file for each name starting with
#   the specified LETTER and combine with the globally defined domain name to
#   perform a short_lookup on each result. The list of names is deleted after
#   use.
range_lookup() {
  local letter="${1}"

  # Download the list of first names
  wget -q http://157.193.215.171/voornamen.list -O /tmp/voornamen.list

  # Search the file for names starting with the specified letter


  # Perform a short_lookup for each matching name


  # Delete any temporary file created


}

# Usage: create_resource_record FQDN
#   Determine a resource record (RR) for the specified fully qualified domain
#   name with a previously unassigned IP address within the (globally defined) 
#   subnet and write the result to a temporary file (see global variables for
#   the correct location).
create_resource_record() {
  local rrname="${1}"

  # Use read_nr_RRs to count the current number of entries. Increment once to
  # determine the host part of the IP address that will be assiciated with the
  # specified name.


  # Add the RR to the temporary resource records file "${rrfile}"
  

}

# Usage: update_dns_RRs 
#   Copy the new resource records in the temporary resource record file to the 
#   server and restart the DNS-service.
update_dns_RRs() {
  # Ensure the SSH key is present
  install_ssh_privkey

  # Use scp to copy the temporary resource records file (populated by
  # the function create_resource_record to the server. Suppress output.
  scp ... "${rrfile}" ...

  # Add the contents of this file to the end of the zone database and make sure
  # the service reads the updated configuration.
  ssh -q -o StrictHostKeyChecking=no vagrant@${dnsip} "
	# commands to be executed on the server VM 	
  "
}

#------------------------------------------------------------------------------
# Main script
#------------------------------------------------------------------------------

# Exit the script if no positional parameters were given.



# Use the appropriate function to (silently) install cowsay and figlet if
# needed



# With a case statement, check if the first positional parameter, matches one
# of the subcommands/options the script understands.
case "${1}" in
  *)
    fancy_lookup ... ;;
esac

# End script
