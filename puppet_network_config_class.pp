# Puppet class for network configuration
class puppet_network_config {
  # Define network configuration parameters
  $interface = $title
  $ip_address = $network_config[$interface]['ip_address']
  $netmask = $network_config[$interface]['netmask']
  $gateway = $network_config[$interface]['gateway']
  $dns_servers = $network_config[$interface]['dns_servers']

  # Create network interface configuration file
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/network_interface.erb'),
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/resolv.conf.erb'),
  }

  # Restart networking service to apply changes
  exec { "restart_network_${interface}":
    command     => "/sbin/ifdown ${interface} && /sbin/ifup ${interface}",
    refreshonly => true,
    subscribe   => [
      File["/etc/network/interfaces.d/${interface}"],
      File['/etc/resolv.conf'],
    ],
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File["/etc/network/interfaces.d/${interface}"],
      File['/etc/resolv.conf'],
    ],
  }
}

# Define a network configuration resource
define network_interface(
  String $ip_address,
  String $netmask,
  Optional[String] $gateway = undef,
  Array[String] $dns_servers = [],
  Boolean $enable = true
) {
  include puppet_network_config

  # Store configuration data
  @@file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/interface.erb'),
  }
}