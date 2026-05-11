// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  // 计算到原点的距离
  def distanceFromOrigin: Double = math.sqrt(x * x + y * y)
  
  // 计算到另一个点的距离
  def distanceTo(other: Point): Double = {
    math.sqrt(math.pow(this.x - other.x, 2) + math.pow(this.y - other.y, 2))
  }
  
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
object PointDemo extends App {
  val p1 = Point(3.0, 4.0)
  val p2 = Point(6.0, 8.0)
  
  println(s"点1: $p1")
  println(s"点2: $p2")
  println(s"点1到原点的距离: ${p1.distanceFromOrigin}")
  println(s"点1到点2的距离: ${p1.distanceTo(p2)}")
}
