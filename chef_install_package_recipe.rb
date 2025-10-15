# Chef recipe to install a package

# Example: Installing the 'curl' package
package 'curl' do
  action :install
end

# You can customize this recipe to install other packages by changing the package name
# For example, to install git:
#
# package 'git' do
#   action :install
# end

# On Ubuntu/Debian systems, you might want to update the package list first:
# execute 'apt-get update' do
#   command 'apt-get update'
#   not_if 'test -f /var/cache/apt/pkgcache.bin'
#   action :run
# end