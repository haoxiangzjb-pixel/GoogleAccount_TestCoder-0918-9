# Recipe to install a package using Chef
#
# This recipe installs the curl package on the system

package 'curl' do
  action :install
end

# Optional: notify when the package is installed
log 'Package installation completed' do
  message 'The curl package has been successfully installed'
  level :info
  action :write
end