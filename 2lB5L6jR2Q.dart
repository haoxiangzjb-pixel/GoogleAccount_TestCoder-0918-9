class Person {
  String name;
  int age;

  // Default constructor
  Person(this.name, this.age);

  // Named constructor
  Person.guest() {
    this.name = 'Guest';
    this.age = 0;
  }

  // Named constructor with parameters
  Person.adult(String name) {
    this.name = name;
    this.age = 18;
  }

  void displayInfo() {
    print('Name: $name, Age: $age');
  }
}

// Example usage:
void main() {
  var person1 = Person('John', 25);
  var person2 = Person.guest();
  var person3 = Person.adult('Jane');

  person1.displayInfo(); // Output: Name: John, Age: 25
  person2.displayInfo(); // Output: Name: Guest, Age: 0
  person3.displayInfo(); // Output: Name: Jane, Age: 18
}