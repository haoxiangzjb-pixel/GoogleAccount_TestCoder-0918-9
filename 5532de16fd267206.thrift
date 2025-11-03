// Random Thrift Service with RPC methods
namespace java com.random.thrift
namespace py random.thrift
namespace go random.thrift

// Data structures
struct Task {
  1: i32 id,
  2: string title,
  3: string description,
  4: bool completed,
  5: i64 createdAt
}

struct User {
  1: i32 id,
  2: string username,
  3: string email
}

// Exceptions
exception TaskNotFound {
  1: string message
}

exception InvalidOperation {
  1: string reason
}

// Service definition with RPC methods
service TaskService {
  // Task operations
  Task createTask(1: Task task) throws (1: InvalidOperation invalidOp),
  Task getTask(1: i32 taskId) throws (1: TaskNotFound notFound),
  Task updateTask(1: Task task) throws (1: TaskNotFound notFound),
  bool deleteTask(1: i32 taskId) throws (1: TaskNotFound notFound),
  list<Task> getAllTasks(1: i32 userId),
  list<Task> getCompletedTasks(1: i32 userId),
  list<Task> getPendingTasks(1: i32 userId),
  
  // User operations
  User createUser(1: User user),
  User getUser(1: i32 userId),
  list<User> getAllUsers(),
  
  // Utility methods
  bool ping(),
  string getVersion(),
  i64 getCurrentTimestamp()
}