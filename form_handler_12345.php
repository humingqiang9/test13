<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Пример обработки данных формы
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';

    // Простая валидация
    if (!empty($name) && !empty($email)) {
        // Здесь можно добавить логику сохранения в базу данных или отправки email
        echo "Спасибо, $name! Ваши данные получены.";
        // Пример логирования
        error_log("Получены данные: Имя - $name, Email - $email");
    } else {
        echo "Пожалуйста, заполните все поля.";
    }
} else {
    // Если не POST, выводим форму
    ?>
    <form method="post">
        <label for="name">Имя:</label>
        <input type="text" id="name" name="name" required><br><br>
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required><br><br>
        <input type="submit" value="Отправить">
    </form>
    <?php
}
?>