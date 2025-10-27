import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

// 使用Ktor客户端发起真实的网络请求
suspend fun fetchNetworkData(): String {
    val client = HttpClient()
    return try {
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Client")
        }
        val responseBody = response.bodyAsText()
        println("请求成功")
        responseBody
    } catch (e: Exception) {
        println("网络请求失败: ${'$'}{e.message}")
        "网络请求失败: ${'$'}{e.message}"
    } finally {
        client.close()
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(10) {
        sb.append(('a'..'z').random())
    }
    return "${'$'}sb.kt"
}

fun main() = runBlocking {
    // 发起网络请求
    val result = fetchNetworkData()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 将结果保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText("// 网络请求结果\nval networkResult = \"$result\"\n")
    
    println("网络请求结果已保存到文件: ${'$'}randomFileName")
    println("文件内容: ${'$'}{file.readText()}")
}