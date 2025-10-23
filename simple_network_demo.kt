import java.io.File
import java.net.URL
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter

fun main() {
    println("创建网络请求示例...")
    
    // 模拟网络响应数据
    val sampleData = """{
    "url": "http://localhost:8000",
    "method": "GET",
    "status": 200,
    "response": {
        "message": "Hello from local server!",
        "timestamp": "${System.currentTimeMillis()}",
        "data": "This is a sample response for Kotlin coroutine network request"
    }
}"""

    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 保存数据到随机命名的.kt文件
    saveToFile(randomFileName, sampleData)
    
    println("数据已保存到文件: $randomFileName")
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