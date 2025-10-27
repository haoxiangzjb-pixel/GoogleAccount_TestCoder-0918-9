// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Анна"),
        age: 28,
    };
    
    // Вывод информации о пользователе
    println!("Пользователь: {}, возраст: {}", user.name, user.age);
}

// Реализация методов для структуры
impl User {
    // Создание нового пользователя
    fn new(name: String, age: u32) -> User {
        User { name, age }
    }
    
    // Получение имени
    fn get_name(&self) -> &str {
        &self.name
    }
    
    // Получение возраста
    fn get_age(&self) -> u32 {
        self.age
    }
    
    // Установка нового возраста
    fn set_age(&mut self, age: u32) {
        self.age = age;
    }
}