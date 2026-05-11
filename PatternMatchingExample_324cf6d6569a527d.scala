// Ejemplo de funciones Scala usando pattern matching

sealed trait Figura
case class Circulo(radio: Double) extends Figura
case class Rectangulo(ancho: Double, alto: Double) extends Figura
case class Triangulo(base: Double, altura: Double) extends Figura

object PatternMatchingExample {

  // Función que calcula el área de una figura usando pattern matching
  def calcularArea(figura: Figura): Double = figura match {
    case Circulo(radio) => Math.PI * radio * radio
    case Rectangulo(ancho, alto) => ancho * alto
    case Triangulo(base, altura) => (base * altura) / 2.0
  }

  // Función que describe una figura usando pattern matching con guards
  def describirFigura(figura: Figura): String = figura match {
    case Circulo(radio) if radio > 10 => "Círculo grande"
    case Circulo(_) => "Círculo pequeño"
    case Rectangulo(ancho, alto) if ancho == alto => "Cuadrado"
    case Rectangulo(_, _) => "Rectángulo"
    case Triangulo(_, _) => "Triángulo"
  }

  // Función que clasifica números usando pattern matching
  def clasificarNumero(n: Int): String = n match {
    case 0 => "Cero"
    case x if x > 0 && x % 2 == 0 => "Par positivo"
    case x if x > 0 => "Impar positivo"
    case x if x < 0 && x % 2 == 0 => "Par negativo"
    case x if x < 0 => "Impar negativo"
    case _ => "Desconocido"
  }

  // Función que procesa listas usando pattern matching
  def procesarLista[T](lista: List[T]): String = lista match {
    case Nil => "Lista vacía"
    case head :: Nil => s"Lista con un elemento: $head"
    case first :: second :: rest => s"Lista con múltiples elementos. Primero: $first, Segundo: $second, Restantes: ${rest.length}"
  }

  def main(args: Array[String]): Unit = {
    val figuras: List[Figura] = List(
      Circulo(5),
      Circulo(15),
      Rectangulo(4, 6),
      Rectangulo(5, 5),
      Triangulo(10, 8)
    )

    println("=== Áreas de figuras ===")
    figuras.foreach { figura =>
      println(s"${describirFigura(figura)}: ${calcularArea(figura)}")
    }

    println("\n=== Clasificación de números ===")
    val numeros = List(-4, -3, 0, 2, 7)
    numeros.foreach { n =>
      println(s"$n es ${clasificarNumero(n)}")
    }

    println("\n=== Procesamiento de listas ===")
    println(procesarLista(List[Int]()))
    println(procesarLista(List(42)))
    println(procesarLista(List(1, 2, 3, 4, 5)))
  }
}
