namespace js user_service
namespace py user_service
namespace java com.example.user

struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: optional string phone,
  5: optional i32 age
}

struct CreateUserRequest {
  1: string name,
  2: string email,
  3: optional string phone,
  4: optional i32 age
}

struct GetUserRequest {
  1: i32 user_id
}

struct UpdateUserRequest {
  1: i32 user_id,
  2: optional string name,
  3: optional string email,
  4: optional string phone,
  5: optional i32 age
}

struct DeleteUserRequest {
  1: i32 user_id
}

enum ErrorCode {
  SUCCESS = 0,
  USER_NOT_FOUND = 1,
  INVALID_INPUT = 2,
  INTERNAL_ERROR = 3
}

struct ErrorResponse {
  1: ErrorCode code,
  2: string message
}

exception UserException {
  1: ErrorResponse error
}

service UserService {
  // Cria um novo usuário e retorna o ID gerado
  i32 createUser(1: CreateUserRequest request) throws (1: UserException ex)

  // Obtém um usuário pelo ID
  User getUser(1: GetUserRequest request) throws (1: UserException ex)

  // Atualiza dados de um usuário existente
  bool updateUser(1: UpdateUserRequest request) throws (1: UserException ex)

  // Remove um usuário pelo ID
  bool deleteUser(1: DeleteUserRequest request) throws (1: UserException ex)

  // Lista todos os usuários com paginação
  list<User> listUsers(1: i32 offset, 2: i32 limit)

  // Verifica se um email já está registrado
  bool emailExists(1: string email)
}
