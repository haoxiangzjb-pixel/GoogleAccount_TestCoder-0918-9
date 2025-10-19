public class StudentDemo {
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "S001", "计算机科学", 3.7);
        Student student2 = new Student();
        
        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("数学");
        student2.setGpa(3.2);
        
        // 显示学生信息
        System.out.println("=== 学生1信息 ===");
        student1.displayStudentInfo();
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        
        System.out.println("\n=== 学生2信息 ===");
        student2.displayStudentInfo();
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        
        // 使用toString方法
        System.out.println("\n=== 学生1的字符串表示 ===");
        System.out.println(student1.toString());
    }
}