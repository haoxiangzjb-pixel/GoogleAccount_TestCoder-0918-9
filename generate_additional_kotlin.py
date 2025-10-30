import uuid
import os

# 另一个Kotlin协程网络请求代码模板，展示不同的使用场景
kotlin_code_2 = '''
import kotlinx.coroutines.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI
import java.time.Duration
import com.google.gson.Gson

class ApiClient {
    private val client = HttpClient.newHttpClient()
    private val gson = Gson()
    
    // 带有重试机制的网络请求
    suspend fun fetchWithRetry(url: String, maxRetries: Int = 3): String? = withContext(Dispatchers.IO) {
        var attempts = 0
        var result: String? = null
        
        while (attempts < maxRetries && result == null) {
            try {
                val request = HttpRequest.newBuilder()
                    .uri(URI(url))
                    .timeout(Duration.ofSeconds(10))
                    .header("Accept", "application/json")
                    .GET()
                    .build()
                
                val response = client.send(request, HttpResponse.BodyHandlers.ofString())
                
                if (response.statusCode() == 200) {
                    result = response.body()
                } else {
                    println("请求失败，状态码: ${response.statusCode()}, 尝试次数: ${attempts + 1}")
                    delay((1000 * (attempts + 1)).toLong()) // 递增延迟
                    attempts++
                }
            } catch (e: Exception) {
                println("请求异常: ${e.message}, 尝试次数: ${attempts + 1}")
                delay((1000 * (attempts + 1)).toLong()) // 递增延迟
                attempts++
            }
        }
        
        result
    }
    
    // 流式处理多个请求
    suspend fun processMultipleRequests(urls: List<String>) = coroutineScope {
        urls.map { url ->
            async {
                println("开始处理: $url")
                val result = fetchWithRetry(url)
                println("完成处理: $url")
                result
            }
        }.awaitAll()  // 等待所有请求完成
    }
    
    // 取消长时间运行的请求
    suspend fun fetchWithTimeout(url: String, timeoutSeconds: Long): String? = withTimeoutOrNull(timeoutSeconds * 1000) {
        fetchWithRetry(url, 1)
    }
}

// 使用示例
fun main() = runBlocking {
    val apiClient = ApiClient()
    
    println("演示带重试机制的网络请求...")
    val result = apiClient.fetchWithRetry("https://httpbin.org/get")
    if (result != null) {
        println("请求成功，响应长度: ${result.length} 字符")
    } else {
        println("请求失败")
    }
    
    println("\\n演示并发处理多个请求...")
    val urls = listOf(
        "https://httpbin.org/delay/1",
        "https://httpbin.org/delay/2",
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://jsonplaceholder.typicode.com/posts/2"
    )
    
    val results = apiClient.processMultipleRequests(urls)
    println("完成 ${results.count { it != null }} / ${results.size} 个请求")
    
    println("\\n演示带超时的请求...")
    val timeoutResult = apiClient.fetchWithTimeout("https://httpbin.org/delay/10", 3) // 10秒延迟，但只允许3秒超时
    if (timeoutResult != null) {
        println("带超时的请求成功")
    } else {
        println("请求超时")
    }
    
    println("\\n程序执行完成！")
}
'''

# 生成另一个随机文件名
random_filename_2 = f"advanced_network_{str(uuid.uuid4())[:8]}.kt"

# 写入文件
with open(f"/workspace/{random_filename_2}", 'w', encoding='utf-8') as f:
    f.write(kotlin_code_2)

print(f"已生成包含高级Kotlin协程网络请求代码的文件: {random_filename_2}")