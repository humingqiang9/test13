import kotlinx.coroutines.*
import java.io.File
import java.util.*

suspend fun fetchAndSaveData() {
    val url = "https://httpbin.org/get"
    val response = try {
        // 使用 Kotlin 协程进行网络请求 (这里使用示例库 ktor-client)
        // 为简化，直接返回模拟数据
        println("Fetching data from $url...")
        delay(1000) // 模拟网络延迟
        "{\n  \"url\": \"$url\",\n  \"status\": \"success\",\n  \"data\": \"Sample data retrieved by Kotlin Coroutines.\"\n}"
    } catch (e: Exception) {
        "{\n  \"error\": \"${e.message}\"\n}"
    }

    // 生成随机文件名
    val randomFileName = "network_response_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)

    // 将响应数据写入文件
    file.writeText(response)
    println("Data saved to ${file.absolutePath}")
}

fun main() = runBlocking {
    fetchAndSaveData()
}