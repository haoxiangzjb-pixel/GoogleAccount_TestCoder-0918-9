class { 'apache':
  ensure => present,
}

apache::vhost { 'default':
  port    => 80,
  docroot => '/var/www/html',
}

service { 'apache2':
  ensure   => running,
  enable   => true,
  require  => Class['apache'],
}
