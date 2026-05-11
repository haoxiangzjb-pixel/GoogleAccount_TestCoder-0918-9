# Chef Cookbook: Firewall Configuration
# This recipe configures firewall rules using the iptables provider

default_action :create

# Install iptables package
package 'iptables' do
  action :install
end

# Flush existing rules and set default policies
execute 'flush-iptables-rules' do
  command 'iptables -F && iptables -X && iptables -P INPUT DROP && iptables -P FORWARD DROP && iptables -P OUTPUT ACCEPT'
  not_if { node['firewall']['skip_flush'] }
  action :run
end

# Allow loopback interface
execute 'allow-loopback' do
  command 'iptables -A INPUT -i lo -j ACCEPT'
  not_if 'iptables -C INPUT -i lo -j ACCEPT 2>/dev/null'
  action :run
end

# Allow established and related connections
execute 'allow-established' do
  command 'iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT'
  not_if 'iptables -C INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT 2>/dev/null'
  action :run
end

# Allow SSH (port 22)
execute 'allow-ssh' do
  command 'iptables -A INPUT -p tcp --dport 22 -j ACCEPT'
  not_if 'iptables -C INPUT -p tcp --dport 22 -j ACCEPT 2>/dev/null'
  action :run
end

# Allow HTTP (port 80)
execute 'allow-http' do
  command 'iptables -A INPUT -p tcp --dport 80 -j ACCEPT'
  not_if 'iptables -C INPUT -p tcp --dport 80 -j ACCEPT 2>/dev/null'
  action :run
end

# Allow HTTPS (port 443)
execute 'allow-https' do
  command 'iptables -A INPUT -p tcp --dport 443 -j ACCEPT'
  not_if 'iptables -C INPUT -p tcp --dport 443 -j ACCEPT 2>/dev/null'
  action :run
end

# Drop invalid packets
execute 'drop-invalid' do
  command 'iptables -A INPUT -m state --state INVALID -j DROP'
  not_if 'iptables -C INPUT -m state --state INVALID -j DROP 2>/dev/null'
  action :run
end

# Log dropped packets (optional)
execute 'log-dropped' do
  command 'iptables -A INPUT -j LOG --log-prefix "IPTables-Dropped: " --log-level 4'
  not_if 'iptables -C INPUT -j LOG --log-prefix "IPTables-Dropped: " --log-level 4 2>/dev/null'
  only_if { node['firewall']['enable_logging'] }
  action :run
end

# Save iptables rules (Debian/Ubuntu)
execute 'save-iptables-debian' do
  command 'iptables-save > /etc/iptables/rules.v4'
  only_if { platform_family?('debian') }
  action :run
end

# Save iptables rules (RHEL/CentOS)
execute 'save-iptables-rhel' do
  command 'service iptables save'
  only_if { platform_family?('rhel') }
  action :run
end
