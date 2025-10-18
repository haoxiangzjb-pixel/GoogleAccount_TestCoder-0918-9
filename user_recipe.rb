# Recipe to create a user

user 'testuser' do
  comment 'Test User'
  uid 1234
  gid 'users'
  home '/home/testuser'
  shell '/bin/bash'
  password '$1$somehash'  # This is a placeholder hash
  action :create
end