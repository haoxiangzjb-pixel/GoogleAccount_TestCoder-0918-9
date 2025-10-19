#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    // Преобразуем структуру в JSON-подобную строку
    let json_string = format!(r#"{{"name": "{}", "age": {}}}"#, user.name, user.age);
    
    // Генерируем случайное имя файла
    use std::time::{SystemTime, UNIX_EPOCH};
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_secs();
    let filename = format!("user_data_{}.json", now);
    
    // Записываем в файл
    std::fs::write(&filename, json_string).expect("Unable to write file");
    
    println!("User data saved to {}", filename);
}