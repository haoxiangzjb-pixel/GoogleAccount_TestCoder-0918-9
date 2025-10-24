# Puppet manifest to install Apache web server
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Firewall configuration if needed
  # exec { 'open_firewall_port_80':
  #   command     => '/usr/sbin/ufw allow 80',
  #   onlyif      => '/usr/sbin/ufw status | grep -q "80.*ALLOW"',
  #   require     => Package['apache2'],
  # }
}

# Apply the class
include apache_install