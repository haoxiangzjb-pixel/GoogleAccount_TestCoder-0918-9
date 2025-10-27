import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun fetchNetworkData(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return "模拟网络请求响应数据"
}

// 将内容保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String) {
    val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("内容已保存到: $randomFileName")
}

fun main() = runBlocking {
    println("开始执行协程网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        fetchNetworkData()
    }
    
    println("接收到响应: $result")
    
    // 创建要保存的内容
    val fileContent = """
        // 通过协程网络请求获取的数据
        val networkData = "$result"
        
        fun printNetworkData() {
            println("网络数据: $networkData")
        }
        
        fun main() {
            printNetworkData()
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    saveToRandomKtFile(fileContent)
    
    println("程序执行完成！")
}