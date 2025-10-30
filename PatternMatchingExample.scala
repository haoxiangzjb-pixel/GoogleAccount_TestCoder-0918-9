object PatternMatchingExample {
  def matchExample(x: Any): String = x match {
    case 1 => "Uno"
    case "dos" => "Dos como string"
    case n: Int if n > 10 => s"Un número entero mayor que 10: $n"
    case s: String => s"Una cadena de texto: $s"
    case List(_, _, _) => "Una lista con exactamente tres elementos"
    case _ => "Algo completamente diferente"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(1))
    println(matchExample("dos"))
    println(matchExample(15))
    println(matchExample("Hola"))
    println(matchExample(List(1, 2, 3)))
    println(matchExample(3.14))
  }
}