import uuid
import os

# Kotlin协程网络请求代码模板
kotlin_code = '''
import kotlinx.coroutines.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI
import java.time.Duration

class NetworkRequestWithCoroutines {
    
    // 使用Kotlin协程发起网络请求的示例
    suspend fun fetchFromApi(url: String): String = withContext(Dispatchers.IO) {
        try {
            // 创建HttpClient实例
            val client = HttpClient.newHttpClient()
            
            // 创建HttpRequest
            val request = HttpRequest.newBuilder()
                .uri(URI(url))
                .timeout(Duration.ofSeconds(30))
                .header("Accept", "application/json")
                .GET()
                .build()
            
            // 发起异步请求
            val response = client.sendAsync(request, java.net.http.HttpResponse.BodyHandlers.ofString())
                .await() // 挂起直到响应完成
                
            response.body()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    // 并发发起多个网络请求
    suspend fun fetchMultipleUrls(urls: List<String>): List<String> {
        return urls.map { url ->
            async { fetchFromApi(url) }  // 启动并发请求
        }.awaitAll()  // 等待所有请求完成
    }
}

// 使用示例
fun main() = runBlocking {
    val network = NetworkRequestWithCoroutines()
    
    // 单个请求示例
    println("发起单个网络请求...")
    val result = network.fetchFromApi("https://httpbin.org/get")
    println("响应长度: ${result.length} 字符")
    
    // 多个并发请求示例
    println("\\n发起多个并发请求...")
    val urls = listOf(
        "https://httpbin.org/delay/1",
        "https://httpbin.org/delay/2",
        "https://httpbin.org/json"
    )
    
    val results = network.fetchMultipleUrls(urls)
    results.forEachIndexed { index, response ->
        println("请求 $index 响应长度: ${response.length} 字符")
    }
    
    println("\\n所有网络请求完成！")
}
'''

# 生成随机文件名
random_filename = f"network_request_{str(uuid.uuid4())[:8]}.kt"

# 写入文件
with open(f"/workspace/{random_filename}", 'w', encoding='utf-8') as f:
    f.write(kotlin_code)

print(f"已生成包含Kotlin协程网络请求代码的文件: {random_filename}")