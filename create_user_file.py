import json
import random
import string

# Определение структуры пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра пользователя
user = User("Alice", 30)

# Преобразование в словарь и затем в JSON
user_data = {"name": user.name, "age": user.age}
json_string = json.dumps(user_data, indent=4)

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".json"

# Запись в файл
with open(random_filename, 'w') as f:
    f.write(json_string)

print(f"User data saved to {random_filename}")