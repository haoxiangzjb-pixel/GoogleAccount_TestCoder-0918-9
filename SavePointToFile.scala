import java.io.PrintWriter
import scala.util.Random

object SavePointToFile {
  def main(args: Array[String]): Unit = {
    // 定义样例类的源代码
    val pointClassSource = """// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}"""

    // 生成随机文件名
    val randomFileName = s"Point_${Random.alphanumeric.take(10).mkString("")}.scala"
    val filePath = s"/workspace/$randomFileName"
    
    // 将样例类定义写入随机命名的文件
    val writer = new PrintWriter(filePath)
    try {
      writer.write(pointClassSource)
      println(s"样例类已保存到文件: $filePath")
    } finally {
      writer.close()
    }
  }
}