// Определение структуры User на Rust
// Это оригинальная структура, которая была запрошена в задании

#[derive(Debug)]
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

    println!("User: {:?}", user);
}