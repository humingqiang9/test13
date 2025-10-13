fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("a", "bb", "hello", "world", "hi", "Kotlin", "!")
    val filteredStrings = filterStrings(strings)
    println(filteredStrings)
}