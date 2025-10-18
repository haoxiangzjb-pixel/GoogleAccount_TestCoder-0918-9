// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointCoordinatesApp {
  def main(args: Array[String]): Unit = {
    // 创建一个坐标点实例
    val point = Point(3.5, 4.2)
    
    // 打印坐标点信息
    println(s"Created point: $point")
    
    // 将坐标点信息保存到文件
    import java.io.PrintWriter
    import scala.util.Random
    
    // 生成随机文件名
    val randomName = (1 to 10).map(_ => Random.nextPrintableChar()).mkString
    val fileName = s"PointData_$randomName.txt"
    
    val writer = new PrintWriter(fileName)
    writer.write(s"Coordinate Point: $point\n")
    writer.write(s"X coordinate: ${point.x}\n")
    writer.write(s"Y coordinate: ${point.y}\n")
    writer.close()
    
    println(s"Point data saved to file: $fileName")
  }
}