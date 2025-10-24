# A simple Chef recipe to install a package

package 'curl' do
  action :install
end

# This recipe installs the curl package
log 'Package installation completed' do
  level :info
end