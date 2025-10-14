mod user_definition;

// Пример использования структуры User
pub fn create_sample_user() -> user_definition::User {
    user_definition::User::new("Alice".to_string(), 30)
}