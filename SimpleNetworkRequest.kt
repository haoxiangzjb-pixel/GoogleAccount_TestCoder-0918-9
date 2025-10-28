import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI
import java.util.*

// 使用Java标准库发起网络请求
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI.create("https://httpbin.org/json"))
                .build()
            
            val response = client.send(request, HttpResponse.BodyHandlers.ofString())
            val responseBody = response.body()
            println("网络请求成功，响应长度: ${responseBody.length} 字符")
            responseBody
        } catch (e: Exception) {
            println("网络请求失败: ${e.message}")
            // 如果网络请求失败，返回一个模拟的响应
            """
            {
                "status": "error",
                "error": "${e.message}",
                "timestamp": "${System.currentTimeMillis()}",
                "fallback_data": {
                    "message": "This is fallback data due to network error"
                }
            }
            """.trimIndent()
        }
    }
}

// 将内容保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "GeneratedFile_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("Content saved to: $randomFileName")
    return randomFileName
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 使用协程发起网络请求
    val result = makeNetworkRequest()
    
    // 创建一个包含网络请求结果的Kotlin代码模板
    val ktContent = """
        // 生成于: ${java.util.Date()}
        // 网络请求结果:
        
        object NetworkResult {
            const val RESPONSE = ${result.replace("\n", "\\n").replace("\"", "\\\"")}
        }
        
        fun printNetworkResult() {
            println("网络请求结果:")
            println(NetworkResult.RESPONSE)
        }
        
        fun main() {
            printNetworkResult()
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val fileName = saveToRandomKtFile(ktContent)
    println("已成功保存网络请求结果到文件: $fileName")
}