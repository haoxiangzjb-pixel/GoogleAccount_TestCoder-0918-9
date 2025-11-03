import random
import string
import os

# Определение структуры данных пользователя
user_data = {
    "name": "Alice Smith",
    "age": 28
}

# Генерация случайного имени файла
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"/workspace/user_{random_name}.rs"

# Запись данных в файл
with open(filename, 'w') as f:
    f.write('#[derive(Debug, Clone)]\n')
    f.write('pub struct User {\n')
    f.write('    pub name: String,\n')
    f.write('    pub age: u32,\n')
    f.write('}\n\n')
    f.write('// Данные пользователя\n')
    f.write(f'// Имя: {user_data["name"]}\n')
    f.write(f'// Возраст: {user_data["age"]}\n')

print(f"Файл создан: {filename}")
print(f"Содержимое: {user_data}")