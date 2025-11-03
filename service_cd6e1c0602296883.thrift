// Thrift service definition with RPC methods
namespace java com.example.service
namespace cpp example.service

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

struct Response {
  1: bool success,
  2: string message,
  3: User user
}

exception UserException {
  1: string message
}

service UserService {
  // Create a new user
  Response createUser(1: User user) throws (1: UserException ex),
  
  // Get user by ID
  Response getUser(1: i32 id) throws (1: UserException ex),
  
  // Update user information
  Response updateUser(1: User user) throws (1: UserException ex),
  
  // Delete user by ID
  Response deleteUser(1: i32 id) throws (1: UserException ex),
  
  // Get all users
  list<User> getAllUsers() throws (1: UserException ex),
  
  // Health check method
  bool ping(),
  
  // Get server status
  string getStatus()
}