use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.txt", rng.gen::<u32>());
    
    // Сохраняем данные в файл
    let serialized = serde_json::to_string(&user).unwrap();
    let mut file = File::create(&random_filename).unwrap();
    file.write_all(serialized.as_bytes()).unwrap();
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}

// Необходимые зависимости для работы с этим кодом:
// [dependencies]
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"
// rand = "0.8"