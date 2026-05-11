#
# Cookbook Name:: firewall
# Recipe:: default
# Description:: Configures iptables firewall rules
#

default['firewall']['allowed_ports'] = [22, 80, 443]

# Install iptables package
package 'iptables' do
  action :install
end

# Flush existing rules and set default policies
execute 'flush-iptables-rules' do
  command 'iptables -F && iptables -X && iptables -P INPUT DROP && iptables -P FORWARD DROP && iptables -P OUTPUT ACCEPT'
  not_if 'iptables -L -n | grep -q "ACCEPT"'
end

# Allow loopback interface
execute 'allow-loopback' do
  command 'iptables -A INPUT -i lo -j ACCEPT'
  not_if 'iptables -L INPUT -n | grep -q "lo.*ACCEPT"'
end

# Allow established and related connections
execute 'allow-established' do
  command 'iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT'
  not_if 'iptables -L INPUT -n | grep -q "ESTABLISHED"'
end

# Allow configured ports
node.default['firewall']['allowed_ports'].each do |port|
  execute "allow-port-#{port}" do
    command "iptables -A INPUT -p tcp --dport #{port} -j ACCEPT"
    not_if "iptables -L INPUT -n | grep -q 'dpt:#{port}'"
  end
end

# Drop invalid packets
execute 'drop-invalid' do
  command 'iptables -A INPUT -m state --state INVALID -j DROP'
  not_if 'iptables -L INPUT -n | grep -q "INVALID.*DROP"'
end

# Log dropped packets (optional, commented out by default)
# execute 'log-dropped' do
#   command 'iptables -A INPUT -j LOG --log-prefix "IPTABLES-DROPPED: "'
#   not_if 'iptables -L INPUT -n | grep -q "LOG"'
# end

# Save iptables rules based on platform
case node['platform_family']
when 'debian'
  execute 'save-iptables-debian' do
    command 'iptables-save > /etc/iptables/rules.v4'
    notifies :run, 'execute[reload-iptables]', :immediately
  end
when 'rhel', 'fedora'
  execute 'save-iptables-rhel' do
    command 'service iptables save'
    notifies :run, 'execute[reload-iptables]', :immediately
  end
end

execute 'reload-iptables' do
  command 'echo "Reloading iptables rules"'
  action :nothing
end
