use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize}; // Для сериализации в/из JSON. Необходима зависимость в Cargo.toml.
use rand::{distributions::Alphanumeric, Rng}; // Для генерации случайного имени файла. Необходима зависимость в Cargo.toml.

// Определение структуры User
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u8,
}

// Функция для генерации случайного имени файла
fn generate_random_filename(extension: &str) -> String {
    let mut rng = rand::thread_rng();
    let random_string: String = rng
        .sample_iter(&Alphanumeric)
        .take(10) // Длина случайной строки
        .map(char::from)
        .collect();
    format!("{}.{}", random_string, extension)
}

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерация случайного имени файла
    let filename = generate_random_filename("json");

    // Сериализация структуры в JSON
    let user_json = serde_json::to_string(&user).expect("Ошибка сериализации в JSON");

    // Открытие файла для записи (создаст новый или перезапишет существующий)
    let mut file = File::create(&filename).expect("Не удалось создать файл");

    // Запись JSON-строки в файл
    file.write_all(user_json.as_bytes()).expect("Не удалось записать в файл");

    println!("Структура пользователя сохранена в файл: {}", filename);
}