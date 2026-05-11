# Recurso Puppet definido para gerenciar múltiplas instâncias de um serviço

define app_instance (
  String $ensure           = 'present',
  Integer $instance_id,
  String $package_name     = 'myapp',
  String $service_name     = 'myapp',
  Optional[String] $config = undef,
) {
  # Nome único para cada instância
  $real_service = "${service_name}_${instance_id}"
  $real_config  = $config ? {
    undef   => "/etc/${package_name}/config_${instance_id}.conf",
    default => $config,
  }

  package { "${package_name}_${instance_id}":
    ensure => $ensure,
    name   => $package_name,
  }

  file { $real_config:
    ensure  => file,
    content => "# Configuração para instância ${instance_id}\nserver_id=${instance_id}\n",
    require => Package["${package_name}_${instance_id}"],
  }

  service { $real_service:
    ensure     => running,
    enable     => true,
    hasrestart => true,
    subscribe  => File[$real_config],
    require    => Package["${package_name}_${instance_id}"],
  }
}

# Declaração de múltiplas instâncias do recurso definido
$app_instances = [1, 2, 3, 4, 5]

$app_instances.each |$id| {
  app_instance { "app_node_${id}":
    instance_id => $id,
    ensure      => 'present',
  }
}
