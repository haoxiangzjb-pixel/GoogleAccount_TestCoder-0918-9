import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

// 使用Kotlin协程发起网络请求的示例
class NetworkRequestHandler {
    
    // 使用协程发起GET请求的函数
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    // 使用协程发起POST请求的函数
    suspend fun makePostRequest(url: String, data: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "POST"
            connection.doOutput = true
            connection.setRequestProperty("Content-Type", "application/json")
            
            connection.outputStream.use { outputStream ->
                outputStream.write(data.toByteArray())
            }
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

// 主函数演示如何使用协程进行网络请求
fun main() = runBlocking {
    val handler = NetworkRequestHandler()
    
    println("发起网络请求示例...")
    
    // 示例1: 发起GET请求
    launch {
        val result = handler.makeGetRequest("https://httpbin.org/get")
        println("GET请求结果: $result")
    }
    
    // 示例2: 发起POST请求
    launch {
        val postData = """{"key": "value", "message": "Hello from Kotlin coroutines!"}"""
        val result = handler.makePostRequest("https://httpbin.org/post", postData)
        println("POST请求结果: $result")
    }
    
    // 并行发起多个请求
    val deferredResults = async {
        val result1 = handler.makeGetRequest("https://httpbin.org/headers")
        val result2 = handler.makeGetRequest("https://httpbin.org/user-agent")
        "请求1结果长度: ${result1.length}, 请求2结果长度: ${result2.length}"
    }
    
    println("并行请求结果: ${deferredResults.await()}")
    
    println("所有请求完成!")
}