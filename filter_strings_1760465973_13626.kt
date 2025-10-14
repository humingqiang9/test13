/**
 * Фильтрует список строк, возвращая только те, длина которых больше 5 символов.
 * @param inputList Список строк для фильтрации.
 * @return Новый список, содержащий строки с длиной больше 5 символов.
 */
fun filterStringsByLength(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 5 }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "world!", "Kotlin", "is", "awesome")
    val filtered = filterStringsByLength(strings)
    println(filtered) // Выведет: [world!, Kotlin, awesome]
}