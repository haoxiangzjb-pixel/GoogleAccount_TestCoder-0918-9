import json
import random
import string

# Определение "структуры" пользователя (аналог Rust-структуры)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("John Doe", 30)

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'

# Преобразуем объект в словарь для сохранения в JSON
user_dict = {
    "name": user.name,
    "age": user.age
}

# Сохраняем в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump(user_dict, f, indent=2, ensure_ascii=False)

print(f"User data saved to file: {random_filename}")
print(f"User: {user_dict}")