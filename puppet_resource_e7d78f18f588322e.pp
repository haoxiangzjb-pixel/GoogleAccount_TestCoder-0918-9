# Recurso definido para gerenciar múltiplas instâncias de uma aplicação
define app_instance(
  String $ensure         = 'present',
  String $instance_id,
  String $package_name   = 'myapp',
  String $service_name   = 'myapp',
  Optional[String] $config = undef,
) {
  # Instalação do pacote específico da instância
  package { "${package_name}-${instance_id}":
    ensure => $ensure,
  }

  # Criação do arquivo de configuração da instância
  if $config {
    file { "/etc/${service_name}/${instance_id}.conf":
      ensure  => file,
      content => $config,
      require => Package["${package_name}-${instance_id}"],
      notify  => Service["${service_name}-${instance_id}"],
    }
  }

  # Gerenciamento do serviço da instância
  service { "${service_name}-${instance_id}":
    ensure     => $ensure,
    enable     => true,
    require    => Package["${package_name}-${instance_id}"],
    subscribe  => File["/etc/${service_name}/${instance_id}.conf"],
  }
}

# Declaração de múltiplas instâncias usando o recurso definido
$instances = [
  { instance_id => 'web01', config => "port=8080\nmax_connections=100" },
  { instance_id => 'web02', config => "port=8081\nmax_connections=150" },
  { instance_id => 'api01',  config => "port=3000\ntimeout=30" },
  { instance_id => 'api02',  config => "port=3001\ntimeout=60" },
  { instance_id => 'worker01', config => "queues=high,default\nworkers=4" },
]

$instances.each |Hash $instance| {
  app_instance { $instance[instance_id]:
    instance_id => $instance[instance_id],
    config      => $instance[config],
  }
}
