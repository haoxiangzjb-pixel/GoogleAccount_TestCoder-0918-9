public class Student {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 获取学生姓名
    public String getName() {
        return name;
    }
    
    // 设置学生姓名
    public void setName(String name) {
        this.name = name;
    }
    
    // 获取学生年龄
    public int getAge() {
        return age;
    }
    
    // 设置学生年龄
    public void setAge(int age) {
        if (age > 0 && age < 150) {
            this.age = age;
        } else {
            System.out.println("年龄输入无效！");
        }
    }
    
    // 获取学生ID
    public String getStudentId() {
        return studentId;
    }
    
    // 设置学生ID
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    // 获取专业
    public String getMajor() {
        return major;
    }
    
    // 设置专业
    public void setMajor(String major) {
        this.major = major;
    }
    
    // 获取GPA
    public double getGpa() {
        return gpa;
    }
    
    // 设置GPA
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        } else {
            System.out.println("GPA输入无效！范围应在0.0到4.0之间。");
        }
    }
    
    // 显示学生信息
    public void displayInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }
    
    // 检查学生是否为优秀学生（GPA >= 3.5）
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }
    
    // 根据GPA判断学生等级
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.8);
        Student student2 = new Student("李四", 19, "2021002", "数学", 3.2);
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println("等级: " + student1.getGradeLevel());
        System.out.println();
        
        student2.displayInfo();
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        System.out.println("等级: " + student2.getGradeLevel());
        System.out.println();
        
        // 测试toString方法
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}