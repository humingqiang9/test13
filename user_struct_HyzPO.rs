// Определение структуры User
#[derive(serde::Serialize, serde::Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создание экземпляра структуры
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерация случайного имени файла
    let random_filename = format!("user_data_{}.ron", rand::random::<u32>());

    // Сериализация и запись в файл
    let data = ron::to_string(&user)?;
    std::fs::write(&random_filename, data)?;

    println!("User struct saved to file: {}", random_filename);
    Ok(())
}