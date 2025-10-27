import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import kotlin.random.Random

// 使用Java的HttpClient发起网络请求
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        try {
            println("发起网络请求...")
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/get"))
                .header("User-Agent", "Kotlin Client")
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            val responseBody = response.body()
            println("请求成功")
            responseBody
        } catch (e: Exception) {
            println("网络请求失败: ${'$'}{e.message}")
            "网络请求失败: ${'$'}{e.message}"
        }
    }
}

fun generateRandomFileName(): String {
    val allowedChars = ('a'..'z') + ('0'..'9')
    val randomString = (1..10)
        .map { allowedChars.random() }
        .joinToString("")
    return "${'$'}randomString.kt"
}

fun main() = runBlocking {
    // 发起网络请求
    val result = fetchNetworkData()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 将结果保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText("// 网络请求结果\nval networkResult = \"\"\"${'$'}result\"\"\"\n")
    
    println("网络请求结果已保存到文件: ${'$'}randomFileName")
    println("文件内容: ${'$'}{file.readText()}")
}