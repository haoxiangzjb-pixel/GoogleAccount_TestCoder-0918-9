import json
import random
import string
import time

# Определение класса User (аналог структуры в Rust)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр класса User
user = User("John Doe", 30)

# Генерируем случайное имя файла
timestamp = int(time.time() * 1000)  # миллисекунды с эпохи Unix
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"user_data_{timestamp}_{random_suffix}.json"

# Сохраняем данные пользователя в файл
with open(filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=2)

print(f"Данные пользователя сохранены в файл: {filename}")