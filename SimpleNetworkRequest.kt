import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun fetchData(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "message": "Hello from network request!",
            "timestamp": "${System.currentTimeMillis()}",
            "status": "success"
        }
    """.trimIndent()
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val chars = ('a'..'z') + ('A'..'Z') + ('0'..'9')
    val sb = StringBuilder()
    repeat(10) {
        sb.append(chars.random())
    }
    return "${sb}.${extension}"
}

// 主函数
fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val result = try {
        withContext(Dispatchers.IO) {
            fetchData()
        }
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        return@runBlocking
    }
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/${randomFileName}"
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """
        /*
         * 网络请求结果保存文件
         * 生成时间: ${java.util.Date()}
         * 随机文件名示例
         */
        
        fun getNetworkResult(): String {
            return \"\"\"$result\"\"\"
        }
        
        fun main() {
            println("网络请求结果:")
            println(getNetworkResult())
        }
    """.trimIndent()
    
    // 使用协程写入文件
    withContext(Dispatchers.IO) {
        java.io.File(filePath).writeText(fileContent)
    }
    
    println("网络请求完成！结果已保存到: $filePath")
    println("\n文件内容预览:")
    println(fileContent)
    
    // 验证文件是否创建成功
    val savedFile = java.io.File(filePath)
    if (savedFile.exists()) {
        println("\n文件已成功创建，大小: ${savedFile.length()} 字节")
    } else {
        println("\n文件创建失败")
    }
}