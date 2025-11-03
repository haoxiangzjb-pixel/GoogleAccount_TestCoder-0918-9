#[derive(Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("Created user: {:?}", user);
    
    // Сохраняем структуру в файл
    save_user_to_file(&user);
}

fn save_user_to_file(user: &User) {
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерируем случайное имя файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    
    let filename = format!("/workspace/user_data_{}.txt", now);
    
    let mut file = File::create(&filename).expect("Unable to create file");
    
    writeln!(file, "User: {{ name: \"{}\", age: {} }}", user.name, user.age)
        .expect("Unable to write data");
    
    println!("User data saved to file: {}", filename);
}