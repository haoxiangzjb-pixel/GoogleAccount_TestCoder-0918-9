import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter

fun main() = runBlocking {
    println("发起网络请求到本地服务器...")
    
    // 发起网络请求获取数据
    val data = fetchData()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 保存数据到随机命名的.kt文件
    saveToFile(randomFileName, data)
    
    println("数据已保存到文件: $randomFileName")
}

suspend fun fetchData(): String = withContext(Dispatchers.IO) {
    try {
        // 使用本地服务器获取数据
        val url = URL("http://localhost:8000")
        val connection = url.openConnection()
        val response = connection.getInputStream().bufferedReader().readText()
        response
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun generateRandomFileName(): String {
    val timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"))
    val randomSuffix = (10000..99999).random()
    return "NetworkResponse_${timestamp}_${randomSuffix}.kt"
}

fun saveToFile(fileName: String, content: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已创建: ${file.absolutePath}")
}