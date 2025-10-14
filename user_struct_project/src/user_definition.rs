// Структура для представления пользователя
pub struct User {
    pub name: String,
    pub age: u32,
}

// Пример функции для создания нового пользователя
impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}