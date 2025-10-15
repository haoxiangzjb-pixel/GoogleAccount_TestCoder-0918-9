# A simple Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# Optional: You can specify a specific package manager if needed
# package 'curl' do
#   provider Chef::Provider::Package::Apt # for Debian/Ubuntu systems
#   action :install
# end