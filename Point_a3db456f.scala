// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  /**
   * 计算当前点到另一个点的欧几里得距离
   * @param other 另一个坐标点
   * @return 两点之间的距离
   */
  def distance(other: Point): Double = {
    val dx = x - other.x
    val dy = y - other.y
    math.sqrt(dx * dx + dy * dy)
  }

  override def toString: String = s"Point($x, $y)"
}

// 示例用法
object PointDemo extends App {
  val p1 = Point(3.0, 4.0)
  val p2 = Point(0.0, 0.0)
  
  println(s"点1: $p1")
  println(s"点2: $p2")
  println(s"两点之间的距离: ${p1.distance(p2)}")
}
