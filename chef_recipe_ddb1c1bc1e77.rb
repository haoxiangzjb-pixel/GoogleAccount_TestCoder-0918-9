# Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Optional: Notify when package installation is complete
ruby_block 'log_package_installation' do
  block do
    Chef::Log.info('Packages have been successfully installed')
  end
  action :run
end
