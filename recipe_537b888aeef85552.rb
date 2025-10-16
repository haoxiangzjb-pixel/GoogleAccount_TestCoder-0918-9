# Chef recipe to install a package

# Install the 'curl' package as an example
package 'curl' do
  action :install
end

# You can customize this recipe to install any package by changing 'curl' to another package name
# For example, to install git:
# package 'git' do
#   action :install
# end