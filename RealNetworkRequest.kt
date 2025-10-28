import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*

// 真实的网络请求函数
suspend fun fetchRealNetworkData(): String = withContext(Dispatchers.IO) {
    val client = OkHttpClient()
    val request = Request.Builder()
        .url("https://httpbin.org/get")  // 使用一个测试API
        .build()
    
    try {
        val response = client.newCall(request).execute()
        val responseBody = response.body?.string() ?: "无响应内容"
        response.close()
        "网络请求成功: ${"$"}responseBody"
    } catch (e: Exception) {
        "网络请求失败: ${"$"}{e.message}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "RealRequestResult_${random.nextInt(10000)}.kt"
    return fileName
}

// 保存内容到文件的函数
fun saveToFile(content: String, fileName: String) {
    val file = File(fileName)
    file.writeText(content)
    println("内容已保存到文件: $fileName")
}

// 主函数
fun main() = runBlocking {
    println("开始发起真实网络请求...")
    
    try {
        // 使用协程发起真实网络请求
        val result = withTimeout(10000) { // 设置10秒超时
            fetchRealNetworkData()
        }
        println("网络请求完成")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        
        // 准备要保存的内容
        val fileContent = """
            // 真实网络请求结果保存文件
            // 生成时间: ${"$"}{java.util.Date()}
            // 请求结果长度: ${"$"}{result.length} 字符
            
            fun getNetworkResult(): String {
                return \"\"\"$result\"\"\"
            }
            
            fun main() {
                println("网络请求结果长度: ${"$"}{getNetworkResult().length}")
                println("网络请求结果预览: ${"$"}{getNetworkResult().take(100)}...")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveToFile(fileContent, randomFileName)
        
        println("程序执行完成!")
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${"$"}{e.message}")
        
        // 即使超时也生成一个文件
        val randomFileName = generateRandomFileName()
        val fileContent = """
            // 网络请求超时记录文件
            // 生成时间: ${"$"}{java.util.Date()}
            // 错误信息: ${"$"}{e.message}
            
            fun getNetworkResult(): String {
                return "网络请求超时"
            }
            
            fun main() {
                println("网络请求超时: ${"$"}{getNetworkResult()}")
            }
        """.trimIndent()
        
        saveToFile(fileContent, randomFileName)
    } catch (e: Exception) {
        println("发生错误: ${"$"}{e.message}")
        
        // 发生错误时也生成一个文件
        val randomFileName = generateRandomFileName()
        val fileContent = """
            // 网络请求错误记录文件
            // 生成时间: ${"$"}{java.util.Date()}
            // 错误信息: ${"$"}{e.message}
            
            fun getNetworkResult(): String {
                return "网络请求错误: ${"$"}{e.message}"
            }
            
            fun main() {
                println("网络请求错误: ${"$"}{getNetworkResult()}")
            }
        """.trimIndent()
        
        saveToFile(fileContent, randomFileName)
    }
}