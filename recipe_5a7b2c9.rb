# Recipe to install a package
#
# Cookbook Name:: my_cookbook
# Recipe:: default

# Install the curl package
package 'curl' do
  action :install
end