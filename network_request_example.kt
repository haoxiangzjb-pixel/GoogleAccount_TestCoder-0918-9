import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 发起GET请求
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "Kotlin-App/1.0")
        
        val response = StringBuilder()
        BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
            var line: String?
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
        }
        
        connection.disconnect()
        response.toString()
    }
    
    /**
     * 发起POST请求
     */
    suspend fun makePostRequest(url: String, body: String): String = withContext(Dispatchers.IO) {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "POST"
        connection.doOutput = true
        connection.setRequestProperty("Content-Type", "application/json")
        
        connection.outputStream.use { outputStream ->
            outputStream.write(body.toByteArray())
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
    }
    
    /**
     * 并发发起多个请求
     */
    suspend fun makeConcurrentRequests(urls: List<String>): List<String> {
        return urls.map { url ->
            async { makeGetRequest(url) }
        }.awaitAll()
    }
}

/**
 * 主函数示例
 */
suspend fun main() {
    val networkClient = NetworkRequestWithCoroutines()
    
    try {
        // 示例1: 单个GET请求
        println("发起单个GET请求...")
        val response = networkClient.makeGetRequest("https://httpbin.org/get")
        println("响应: ${response.take(100)}...") // 只打印前100个字符
        
        // 示例2: 并发请求
        println("\n发起并发请求...")
        val urls = listOf(
            "https://httpbin.org/get?param1=value1",
            "https://httpbin.org/get?param2=value2",
            "https://httpbin.org/uuid"
        )
        
        val responses = networkClient.makeConcurrentRequests(urls)
        responses.forEachIndexed { index, resp ->
            println("响应 $index: ${resp.take(50)}...")
        }
        
        // 示例3: POST请求
        println("\n发起POST请求...")
        val postData = """{"name": "Kotlin", "version": "1.8"}"""
        val postResponse = networkClient.makePostRequest("https://httpbin.org/post", postData)
        println("POST响应: ${postResponse.take(100)}...")
        
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
        e.printStackTrace()
    }
}