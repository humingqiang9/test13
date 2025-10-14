import kotlinx.coroutines.*
import java.io.File
import java.util.*

suspend fun fetchData(): String {
    // 模拟网络请求延迟
    delay(1000)
    return "Data fetched at ${Date()}"
}

fun main() = runBlocking {
    val data = fetchData()
    val fileName = "output_${UUID.randomUUID()}.txt"
    File(fileName).writeText(data)
    println("Data saved to $fileName")
}
