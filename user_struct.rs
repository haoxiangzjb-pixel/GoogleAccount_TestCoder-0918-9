use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла на основе текущего времени и случайного числа
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let mut rng = rand::thread_rng();
    let random_suffix = rng.gen::<u32>();
    let filename = format!("user_data_{}_{}.txt", now, random_suffix);

    // Открываем файл для записи
    let mut file = File::create(&filename).expect("Не удалось создать файл");

    // Записываем данные пользователя в файл
    writeln!(file, "User: {{ name: '{}', age: {} }}", user.name, user.age)
        .expect("Не удалось записать в файл");

    println!("Данные пользователя сохранены в файл: {}", filename);
}