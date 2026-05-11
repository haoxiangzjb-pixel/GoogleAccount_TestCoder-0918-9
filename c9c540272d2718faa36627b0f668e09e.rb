# Chef recipe to install a package
# This recipe installs the nginx package as an example

package 'nginx' do
  action :install
end
