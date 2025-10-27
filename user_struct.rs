// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    // Вывод информации о пользователе
    println!("Пользователь: {}, возраст: {}", user.name, user.age);
    
    // Сохранение в файл (в формате Rust кода)
    use std::fs::File;
    use std::io::Write;
    
    // Генерация случайного имени файла (с использованием текущего времени в названии)
    use std::time::{SystemTime, UNIX_EPOCH};
    let time = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_secs();
    let filename = format!("/workspace/user_data_{}.rs", time);
    
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    writeln!(file, "struct User {{").expect("Не удалось записать в файл");
    writeln!(file, "    name: String,").expect("Не удалось записать в файл");
    writeln!(file, "    age: u32,").expect("Не удалось записать в файл");
    writeln!(file, "}}").expect("Не удалось записать в файл");
    
    println!("Файл структуры сохранен как: {}", filename);
}