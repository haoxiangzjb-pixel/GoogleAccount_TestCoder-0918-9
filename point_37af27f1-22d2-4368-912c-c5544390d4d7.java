// 模拟Scala样例类功能的Java类 - 表示坐标点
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
        // 示例使用
        Point point = new Point(3.5, 7.2);
        System.out.println(point);
    }
}
