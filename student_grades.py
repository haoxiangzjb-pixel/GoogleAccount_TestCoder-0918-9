import random

# Create a table (list in Python) to store student grades
student_grades = [
    {"name": "Alice", "score": 85},
    {"name": "Bob", "score": 92},
    {"name": "Charlie", "score": 78},
    {"name": "Diana", "score": 96},
    {"name": "Eve", "score": 88}
]

# Function to calculate average grade
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    total = sum(student["score"] for student in grades)
    return total / len(grades)

# Calculate and print the average
avg_score = calculate_average(student_grades)
print("Student Grades:")
for student in student_grades:
    print(f"{student['name']}: {student['score']}")

print(f"\nAverage Score: {avg_score:.2f}")

# Save the data to a new file with random name (as Lua table format)
random_name = f"student_data_{random.randint(100000, 999999)}.lua"
with open(random_name, 'w') as file:
    file.write("-- Student grades data and average\n")
    file.write("local student_grades = {\n")
    for student in student_grades:
        file.write(f"    {{name = \\\"{student['name']}\\\", score = {student['score']}}},\n")
    file.write("}\n\n")
    file.write(f"-- Average score: {avg_score:.2f}\n")
    file.write("return {grades = student_grades, average = " + f"{avg_score:.2f}" + "}\n")
    
print(f"\nData saved to: {random_name}")