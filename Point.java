import java.io.PrintWriter;
import java.io.IOException;
import java.util.UUID;

// 模拟Scala样例类功能的Java类
class Point {
    private final double x;
    private final double y;
    
    // 构造函数
    public Point(double x, double y) {
        this.x = x;
        this.y = y;
    }
    
    // 获取x坐标
    public double getX() {
        return x;
    }
    
    // 获取y坐标
    public double getY() {
        return y;
    }
    
    // 重写toString方法，类似Scala样例类的默认行为
    @Override
    public String toString() {
        return String.format("Point(%f, %f)", x, y);
    }
    
    // 生成copy方法，类似Scala样例类的copy功能
    public Point copy(double newX, double newY) {
        return new Point(newX, newY);
    }
    
    // equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Point point = (Point) obj;
        return Double.compare(point.x, x) == 0 && Double.compare(point.y, y) == 0;
    }
    
    // hashCode方法
    @Override
    public int hashCode() {
        return java.util.Objects.hash(x, y);
    }
    
    public static void main(String[] args) {
        try {
            // 创建一个示例点
            Point point = new Point(3.5, 7.2);
            
            // 生成随机文件名（使用UUID确保随机性）
            String randomFileName = "point_" + UUID.randomUUID().toString() + ".java";
            
            // 将类定义保存到随机命名的文件中
            PrintWriter writer = new PrintWriter(randomFileName);
            writer.write(
                "// 模拟Scala样例类功能的Java类 - 表示坐标点\n" +
                "class Point {\n" +
                "    private final double x;\n" +
                "    private final double y;\n" +
                "    \n" +
                "    // 构造函数\n" +
                "    public Point(double x, double y) {\n" +
                "        this.x = x;\n" +
                "        this.y = y;\n" +
                "    }\n" +
                "    \n" +
                "    // 获取x坐标\n" +
                "    public double getX() {\n" +
                "        return x;\n" +
                "    }\n" +
                "    \n" +
                "    // 获取y坐标\n" +
                "    public double getY() {\n" +
                "        return y;\n" +
                "    }\n" +
                "    \n" +
                "    // 重写toString方法，类似Scala样例类的默认行为\n" +
                "    @Override\n" +
                "    public String toString() {\n" +
                "        return String.format(\"Point(%f, %f)\", x, y);\n" +
                "    }\n" +
                "    \n" +
                "    // 生成copy方法，类似Scala样例类的copy功能\n" +
                "    public Point copy(double newX, double newY) {\n" +
                "        return new Point(newX, newY);\n" +
                "    }\n" +
                "    \n" +
                "    // equals方法\n" +
                "    @Override\n" +
                "    public boolean equals(Object obj) {\n" +
                "        if (this == obj) return true;\n" +
                "        if (obj == null || getClass() != obj.getClass()) return false;\n" +
                "        Point point = (Point) obj;\n" +
                "        return Double.compare(point.x, x) == 0 && Double.compare(point.y, y) == 0;\n" +
                "    }\n" +
                "    \n" +
                "    // hashCode方法\n" +
                "    @Override\n" +
                "    public int hashCode() {\n" +
                "        return java.util.Objects.hash(x, y);\n" +
                "    }\n" +
                "    \n" +
                "    public static void main(String[] args) {\n" +
                "        // 示例使用\n" +
                "        Point point = new Point(" + point.x + ", " + point.y + ");\n" +
                "        System.out.println(point);\n" +
                "    }\n" +
                "}\n"
            );
            writer.close();
            
            System.out.println("坐标点类已保存到文件: " + randomFileName);
            System.out.println("坐标点: " + point);
            
        } catch (IOException e) {
            System.err.println("写入文件时发生错误: " + e.getMessage());
        }
    }
}