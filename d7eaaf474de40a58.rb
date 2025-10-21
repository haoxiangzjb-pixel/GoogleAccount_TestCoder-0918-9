# Chef recipe to create a user
user 'example_user' do
  comment 'Example User'
  uid 1001
  gid 'users'
  home '/home/example_user'
  shell '/bin/bash'
  password '$1$somehash'  # This is a placeholder hash
  action [:create, :manage]
end