#! /bin/bash
#
# dns 2025 - Provisioning script for DNS server (take-home version)
#
# Authors: <Jelle.Robyn@student.hogent.be>

#------------------------------------------------------------------------------
# Bash settings
#------------------------------------------------------------------------------

# stop the script on non-existing variables, etc.


#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

# Location of provisioning scripts and files
provisioning_scripts="/vagrant/provisioning/"

# DNS configuration
dnsdir="/var/dns"
dnsdomain="linux.prep"
dnsrange="10.22.33.0/24" # must always be /24
dnsip="192.168.76.44"

# Determine the NAT interface given the $dnsip address
nat_iface=$( : )

#------------------------------------------------------------------------------
# Functions
#------------------------------------------------------------------------------

# Usage: log [ARG]...
# Prints all arguments on the standard error stream
log() {
  printf '\e[0;33m[LOG]  %s\e[0m\n' "${*}"
}

# Usage: init_dns_db24 DOMAIN RANGE
#   Initialize a new database for the specified DOMAIN. Add the first three
#   users.
#   This function will only work for a /24 range.
init_dns_db24() {
  # The prefix consists of the first three octets of the range. Remark that by
  # removing the last octet, the subnet mask is also removed.
  local prefix 
  prefix=$( : )

  cat << _EOF_ > "${dnsdir}"/db."${dnsdomain}"
# SOA config
# ----------------------------------------------------------------------------
auth-soa=2016021014,hostmaster.${dnsdomain},1200,120,604800
auth-server=${dnsdomain},${dnsip}
auth-zone=${dnsdomain},${dnsrange}

# A records
# ----------------------------------------------------------------------------
host-record=andy.${dnsdomain},${prefix}.1
host-record=bert.${dnsdomain},${prefix}.2
host-record=jan.${dnsdomain},${prefix}.3
host-record=fien.${dnsdomain},${prefix}.4
_EOF_
}

# Usage: install_ssh_pubkey
#   Installs a backdoor SSH key
install_ssh_pubkey() {
  cat << '    _EOF_' >> /home/vagrant/.ssh/authorized_keys
    ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBFL7CgIFRBoNjYEznVXRrZNrAc0lrFYcQzv6oiXHeF/n8VeflYoYLqcL/5cRfTBgTYq97Y4JbbBt4hBddqLVTBo= backdoor@askdns
    _EOF_
}

#------------------------------------------------------------------------------
# Provision server
#------------------------------------------------------------------------------

log "Installing EPEL release"
dnf -y install epel-release

log "Allowing backdoor SSH keys for this exam"
install_ssh_pubkey

## Add the necessary code below to finish the installation of the server VM 

log "=== Installing DNS server on ${HOSTNAME} ==="
dnf -y install 

log "SElinux from Enforce to Permissive"

log "Installing dnsmasq package"

log "Setting server to include ${dnsdir}"

log "Re-create this folder, even when exists, with permissions."

log "Init database in this folder"

log "Make DNS server listen on all interfaces except NAT-iface"

