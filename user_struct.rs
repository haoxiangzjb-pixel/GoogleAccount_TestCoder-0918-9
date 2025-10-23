use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_number = rng.gen::<u32>();
    let filename = format!("user_data_{}.txt", random_number);

    // Сохраняем данные в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");

    println!("Данные пользователя сохранены в файл: {}", filename);
    println!("Информация о пользователе: {:?}", user);
}