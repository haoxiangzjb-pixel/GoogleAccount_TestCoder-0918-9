// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

import scala.util.Random
import java.io.PrintWriter
import java.io.File

object SavePointToFile {
  def main(args: Array[String]): Unit = {
    // 创建一个Point样例类的实例
    val point = Point(3.5, 7.2)
    
    // 生成随机文件名
    val randomFileName = s"point_${Random.nextInt(10000)}.txt"
    
    // 将Point实例保存到文件
    val writer = new PrintWriter(new File(randomFileName))
    writer.write(point.toString)
    writer.close()
    
    println(s"Point $point has been saved to file: $randomFileName")
  }
}