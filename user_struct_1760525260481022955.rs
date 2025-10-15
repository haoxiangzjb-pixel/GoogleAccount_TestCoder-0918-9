// Определяем структуру User
#[derive(serde::Serialize, serde::Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерируем случайное имя файла для сохранения
    let data_file = format!("/tmp/user_data_{}.ron", rand::random::<u64>());
    println!("Сохраняем данные пользователя в файл: {}", data_file);

    // Сериализуем структуру в формат RON и записываем в файл
    let ron_data = ron::ser::to_string_pretty(&user, ron::ser::PrettyConfig::default()).unwrap();
    std::fs::write(&data_file, ron_data).expect("Не удалось записать файл");

    println!("Структура User сохранена в {}", data_file);
}