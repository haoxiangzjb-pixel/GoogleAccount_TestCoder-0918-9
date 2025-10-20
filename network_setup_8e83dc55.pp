# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = true
) {
  
  # If DHCP is enabled, configure the interface for DHCP
  if $dhcp {
    # Remove any static IP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => absent,
      require => Package['network-manager'],
    }
    
    # Configure interface for DHCP
    file_line { "dhcp_config_${interface}":
      path    => '/etc/network/interfaces',
      match   => "^iface ${interface} inet static",
      line    => "iface ${interface} inet dhcp",
      replace => true,
    }
  } else {
    # Configure static IP address
    if $ip_address and $netmask {
      file_line { "static_ip_config_${interface}":
        path  => "/etc/network/interfaces.d/${interface}.cfg",
        line  => "iface ${interface} inet static",
      }
      
      file_line { "address_config_${interface}":
        path  => "/etc/network/interfaces.d/${interface}.cfg",
        line  => "    address ${ip_address}",
        require => File_line["static_ip_config_${interface}"],
      }
      
      file_line { "netmask_config_${interface}":
        path  => "/etc/network/interfaces.d/${interface}.cfg",
        line  => "    netmask ${netmask}",
        require => File_line["address_config_${interface}"],
      }
      
      # Configure gateway if provided
      if $gateway {
        file_line { "gateway_config_${interface}":
          path  => "/etc/network/interfaces.d/${interface}.cfg",
          line  => "    gateway ${gateway}",
          require => File_line["netmask_config_${interface}"],
        }
      }
      
      # Configure DNS servers if provided
      if $dns_servers {
        $dns_string = join($dns_servers, ' ')
        file_line { "dns_config_${interface}":
          path  => "/etc/network/interfaces.d/${interface}.cfg",
          line  => "    dns-nameservers ${dns_string}",
          require => File_line["netmask_config_${interface}"],
        }
      }
    }
  }
  
  # Manage network interface state
  exec { "restart_network_${interface}":
    command     => "/sbin/ifdown ${interface} && /sbin/ifup ${interface}",
    refreshonly => true,
    subscribe   => [File_line["static_ip_config_${interface}"], File_line["dhcp_config_${interface}"]],
  }
  
  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }
  
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
    subscribe => Exec["restart_network_${interface}"],
  }
}

# Define a network interface resource
define network_interface(
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = true
) {
  include puppet_network_config
  
  # Call the main class with specific interface parameters
  class { 'puppet_network_config':
    interface   => $name,
    ip_address  => $ip_address,
    netmask     => $netmask,
    gateway     => $gateway,
    dns_servers => $dns_servers,
    dhcp        => $dhcp,
  }
}