object PatternMatchingExample {

  // Define a sealed trait and case classes for pattern matching
  sealed trait Shape
  case class Circle(radius: Double) extends Shape
  case class Rectangle(width: Double, height: Double) extends Shape
  case class Triangle(base: Double, height: Double) extends Shape

  /**
   * Function that uses pattern matching to calculate the area of different shapes
   */
  def calculateArea(shape: Shape): Double = shape match {
    case Circle(r) =>
      math.Pi * r * r

    case Rectangle(w, h) =>
      w * h

    case Triangle(b, h) =>
      0.5 * b * h

    case _ =>
      throw new IllegalArgumentException("Unknown shape")
  }

  /**
   * Function that uses pattern matching to describe a shape
   */
  def describeShape(shape: Shape): String = shape match {
    case Circle(r) => s"A circle with radius $r"
    case Rectangle(w, h) => s"A rectangle with width $w and height $h"
    case Triangle(b, h) => s"A triangle with base $b and height $h"
  }

  /**
   * Function demonstrating pattern matching with guards
   */
  def classifyNumber(n: Int): String = n match {
    case x if x < 0 => "Negative number"
    case 0 => "Zero"
    case x if x > 0 && x < 10 => "Single digit positive"
    case x if x >= 10 && x < 100 => "Double digit positive"
    case _ => "Large positive number"
  }

  def main(args: Array[String]): Unit = {
    val shapes: List[Shape] = List(
      Circle(5.0),
      Rectangle(4.0, 6.0),
      Triangle(3.0, 8.0)
    )

    println("Shape Areas:")
    shapes.foreach { shape =>
      println(s"${describeShape(shape)} - Area: ${calculateArea(shape)}")
    }

    println("\nNumber Classification:")
    val numbers = List(-5, 0, 7, 42, 150)
    numbers.foreach { n =>
      println(s"$n is: ${classifyNumber(n)}")
    }
  }
}
