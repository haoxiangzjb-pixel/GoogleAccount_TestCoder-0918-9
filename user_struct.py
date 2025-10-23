import json
import random
import string

class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def generate_random_filename():
    # Генерируем случайное имя файла
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"user_data_{random_string}.json"

def main():
    # Создаем экземпляр класса User (аналог структуры в Rust)
    user = User("Алексей", 30)
    
    # Генерируем случайное имя файла
    filename = generate_random_filename()
    
    # Сохраняем данные в файл
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=2)
    
    print(f"Данные пользователя сохранены в файл: {filename}")
    print(f"Информация о пользователе: Имя - {user.name}, Возраст - {user.age}")

if __name__ == "__main__":
    main()