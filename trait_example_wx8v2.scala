// Scala trait with both abstract and concrete methods
trait Animal {
  // Abstract methods (no implementation)
  def makeSound(): String
  def move(): String
  
  // Concrete method (with implementation)
  def sleep(): String = {
    "The animal is sleeping..."
  }
  
  // Another concrete method that uses abstract methods
  def describe(): String = {
    s"This animal makes sound: ${makeSound()} and moves by: ${move()}"
  }
}

// Example implementation of the trait
class Dog extends Animal {
  def makeSound(): String = "Woof!"
  def move(): String = "Running on four legs"
}

// Another example implementation
class Bird extends Animal {
  def makeSound(): String = "Tweet!"
  def move(): String = "Flying with wings"
}