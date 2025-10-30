import json
import random

class StudentGradeSystem:
    def __init__(self):
        self.students = []
    
    def add_student(self, name, student_id):
        """添加学生"""
        student = {
            'id': student_id,
            'name': name,
            'grades': []
        }
        self.students.append(student)
        print(f"已添加学生: {name} (ID: {student_id})")
    
    def add_grade(self, student_id, subject, score):
        """录入成绩"""
        student = self.get_student(student_id)
        if student:
            student['grades'].append({'subject': subject, 'score': score})
            print(f"已为 {student['name']} 录入 {subject} 成绩: {score}")
        else:
            print(f"未找到ID为 {student_id} 的学生")
    
    def get_student(self, student_id):
        """获取学生信息"""
        for student in self.students:
            if student['id'] == student_id:
                return student
        return None
    
    def calculate_average(self, student_id):
        """计算学生平均分"""
        student = self.get_student(student_id)
        if not student:
            print(f"未找到ID为 {student_id} 的学生")
            return None
        
        if len(student['grades']) == 0:
            print(f"{student['name']} 暂无成绩记录")
            return 0
        
        total = sum(grade['score'] for grade in student['grades'])
        return total / len(student['grades'])
    
    def class_average(self, subject=None):
        """计算全班平均分"""
        total = 0
        count = 0
        
        for student in self.students:
            for grade in student['grades']:
                if subject is None or grade['subject'] == subject:
                    total += grade['score']
                    count += 1
        
        if count == 0:
            print(f"没有找到科目为 {subject or '全部'} 的成绩记录")
            return 0
        
        return total / count
    
    def print_transcript(self, student_id):
        """显示学生成绩单"""
        student = self.get_student(student_id)
        if not student:
            print(f"未找到ID为 {student_id} 的学生")
            return
        
        print(f"\n{'='*10} {student['name']} 的成绩单 {'='*10}")
        print(f"学号: {student['id']}")
        
        if len(student['grades']) == 0:
            print("暂无成绩记录")
            print(f"{'='*36}\n")
            return
        
        for grade in student['grades']:
            print(f"{grade['subject']}: {grade['score']}分")
        
        avg = self.calculate_average(student_id)
        print(f"平均分: {avg:.2f}分")
        print(f"{'='*36}\n")
    
    def print_class_report(self):
        """显示全班成绩统计"""
        print(f"\n{'='*10} 全班成绩统计 {'='*10}")
        print(f"学生总数: {len(self.students)}")
        
        for student in self.students:
            avg = self.calculate_average(student['id'])
            print(f"{student['name']} (ID: {student['id']}) 平均分: {avg:.2f}分")
        
        class_avg = self.class_average()
        print(f"全班总平均分: {class_avg:.2f}分")
        print(f"{'='*28}\n")
    
    def rank_students(self):
        """按平均分排序学生"""
        ranked = []
        for student in self.students:
            avg = self.calculate_average(student['id'])
            if avg is not None:
                ranked.append({
                    'name': student['name'],
                    'id': student['id'],
                    'average': avg
                })
        
        # 按平均分降序排序
        ranked.sort(key=lambda x: x['average'], reverse=True)
        
        print(f"\n{'='*10} 学生排名 {'='*10}")
        for i, student in enumerate(ranked, 1):
            print(f"{i}. {student['name']} (ID: {student['id']}) 平均分: {student['average']:.2f}分")
        print(f"{'='*24}\n")
    
    def init_sample_data(self):
        """初始化示例数据"""
        self.add_student("张三", "001")
        self.add_student("李四", "002")
        self.add_student("王五", "003")
        self.add_student("赵六", "004")
        self.add_student("孙七", "005")
        
        # 为学生录入成绩
        subjects = ["数学", "语文", "英语"]
        scores_001 = [85, 78, 92]
        scores_002 = [90, 88, 85]
        scores_003 = [78, 82, 80]
        scores_004 = [95, 89, 93]
        scores_005 = [87, 85, 88]
        
        for i, subject in enumerate(subjects):
            self.add_grade("001", subject, scores_001[i])
            self.add_grade("002", subject, scores_002[i])
            self.add_grade("003", subject, scores_003[i])
            self.add_grade("004", subject, scores_004[i])
            self.add_grade("005", subject, scores_005[i])
    
    def save_to_lua_format(self):
        """保存为Lua格式文件"""
        # 生成随机文件名
        random_name = f"grade_data_{random.randint(10000, 99999)}.lua"
        
        lua_content = "-- 学生成绩数据\n"
        lua_content += "local studentData = {\n"
        lua_content += "    students = {\n"
        
        for student in self.students:
            lua_content += f"        {{\n"
            lua_content += f"            id = '{student['id']}',\n"
            lua_content += f"            name = '{student['name']}',\n"
            lua_content += f"            grades = {{\n"
            
            for grade in student['grades']:
                lua_content += f"                {{subject = '{grade['subject']}', score = {grade['score']}}},\n"
            
            lua_content += f"            }},\n"
            # 添加学生平均分
            avg = self.calculate_average(student['id'])
            lua_content += f"            average = {avg:.2f}\n"
            lua_content += f"        }},\n"
        
        lua_content += "    },\n"
        
        # 添加全班统计信息
        lua_content += f"    classStats = {{\n"
        lua_content += f"        totalStudents = {len(self.students)},\n"
        lua_content += f"        classAverage = {self.class_average():.2f}\n"
        lua_content += f"    }}\n"
        lua_content += "}\n\n"
        lua_content += "return studentData\n"
        
        with open(random_name, 'w', encoding='utf-8') as f:
            f.write(lua_content)
        
        print(f"学生成绩数据已保存到Lua格式文件: {random_name}")
        return random_name

# 运行示例
print("学生成绩管理系统")
print("==================")

# 创建系统实例
system = StudentGradeSystem()

# 初始化示例数据
system.init_sample_data()

# 显示所有学生成绩单
for student in system.students:
    system.print_transcript(student['id'])

# 显示全班统计
system.print_class_report()

# 显示学生排名
system.rank_students()

# 保存为Lua格式文件
lua_file = system.save_to_lua_format()

print(f"\n生成的Lua文件内容预览:\n")
with open(lua_file, 'r', encoding='utf-8') as f:
    content = f.read()
    print(content[:1000])  # 只显示前1000个字符
    if len(content) > 1000:
        print("... (内容过长，已截断)")