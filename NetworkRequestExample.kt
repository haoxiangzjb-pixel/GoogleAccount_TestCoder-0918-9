import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchData(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "message": "Hello from network request!",
            "timestamp": "${System.currentTimeMillis()}",
            "random": ${Random().nextInt(1000)}
        }
    """.trimIndent()
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb}.${extension}"
}

// 主函数
fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        fetchData()
    }
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/${randomFileName}"
    
    // 将结果保存到随机命名的.kt文件中
    File(filePath).writeText("""
        // 网络请求结果保存文件
        // 生成时间: ${Date()}
        
        fun getNetworkResult(): String {
            return \"\"\"$result\"\"\"
        }
        
        fun main() {
            println("网络请求结果:")
            println(getNetworkResult())
        }
    """.trimIndent())
    
    println("网络请求完成！结果已保存到: $filePath")
    println("文件内容:")
    println(File(filePath).readText())
}