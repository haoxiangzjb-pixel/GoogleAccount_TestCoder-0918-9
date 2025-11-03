class MyClass {
  String name;
  int age;

  // Default constructor
  MyClass(this.name, this.age);

  // Named constructor
  MyClass.guest() {
    this.name = 'Guest';
    this.age = 0;
  }

  // Named constructor with parameters
  MyClass.adult(String name) {
    this.name = name;
    this.age = 18;
  }

  void displayInfo() {
    print('Name: $name, Age: $age');
  }
}

// Example usage:
void main() {
  var person1 = MyClass('John', 25);
  var person2 = MyClass.guest();
  var person3 = MyClass.adult('Jane');

  person1.displayInfo(); // Output: Name: John, Age: 25
  person2.displayInfo(); // Output: Name: Guest, Age: 0
  person3.displayInfo(); // Output: Name: Jane, Age: 18
}