// Для работы с JSON в Rust обычно используют crate serde
// Добавьте в Cargo.toml:
// [dependencies]
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"

use serde::{Deserialize, Serialize};

// Определение структуры пользователя с полями имя и возраст
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Сергей"),
        age: 35,
    };
    
    // Сериализация в JSON
    let json_string = serde_json::to_string(&user).expect("Не удалось сериализовать в JSON");
    println!("JSON строка: {}", json_string);
    
    // Десериализация из JSON
    let parsed_user: User = serde_json::from_str(&json_string).expect("Не удалось десериализовать из JSON");
    println!("Десериализованный пользователь: {}, возраст: {}", parsed_user.name, parsed_user.age);
}

// Пример использования без serde (ручная сериализация)
impl User {
    // Преобразование в простой JSON-подобный формат
    fn to_json(&self) -> String {
        format!("{{\"name\":\"{}\",\"age\":{}}}", self.name, self.age)
    }
    
    // Создание из JSON-подобной строки (упрощённый парсер)
    fn from_json(json_str: &str) -> Option<User> {
        // В реальном приложении используйте полноценный JSON-парсер
        // Этот пример просто для демонстрации
        if json_str.contains("name") && json_str.contains("age") {
            // В целях демонстрации возвращаем фиктивные данные
            Some(User {
                name: String::from("Из JSON"),
                age: 99,
            })
        } else {
            None
        }
    }
}