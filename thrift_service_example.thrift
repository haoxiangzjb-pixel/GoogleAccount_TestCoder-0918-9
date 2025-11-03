// Define the namespace for different languages
namespace java com.example.thrift
namespace py example.thrift
namespace go example.thrift

// Define a simple data structure
struct Person {
  1: i32 id,
  2: string name,
  3: i32 age,
  4: string email
}

// Define an exception
exception PersonNotFound {
  1: string message
}

// Define the main service with RPC methods
service PersonService {
  // Create a new person
  Person createPerson(1: Person person),
  
  // Get a person by ID
  Person getPerson(1: i32 id) throws (1: PersonNotFound notFound),
  
  // Update an existing person
  Person updatePerson(1: Person person) throws (1: PersonNotFound notFound),
  
  // Delete a person by ID
  bool deletePerson(1: i32 id) throws (1: PersonNotFound notFound),
  
  // Get all persons
  list<Person> getAllPersons(),
  
  // Search persons by name
  list<Person> searchPersonsByName(1: string name),
  
  // Ping method for testing
  string ping(),
  
  // Get server status
  bool isServerAlive()
}