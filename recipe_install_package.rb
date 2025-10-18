# Recipe to install a package using Chef

# Install the curl package
package 'curl' do
  action :install
end

# You can add more packages as needed
# Example:
# package 'wget' do
#   action :install
# end