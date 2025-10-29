import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import javax.net.ssl.HttpsURLConnection
import kotlin.random.Random

// 简单的HTTP GET请求函数
fun httpGet(url: String): String {
    val obj = URL(url)
    val con: HttpsURLConnection = obj.openConnection() as HttpsURLConnection
    con.requestMethod = "GET"
    con.setRequestProperty("User-Agent", "Kotlin App")

    val responseCode = con.responseCode
    println("发送GET请求到: $url")
    println("响应代码: $responseCode")

    val response = StringBuffer()
    val inputStream = if (responseCode == 200) con.inputStream else con.errorStream
    inputStream?.let {
        val reader = it.bufferedReader()
        var line: String?
        while (reader.readLine().also { line = it } != null) {
            response.append(line)
        }
        reader.close()
    }

    con.disconnect()
    return response.toString()
}

// 生成随机文件名
fun generateRandomKotlinFileName(): String {
    val letters = ('a'..'z') + ('A'..'Z')
    val numbers = ('0'..'9')
    val chars = letters + numbers
    
    val randomName = (1..10)
        .map { chars.random() }
        .joinToString("")
    
    return "${randomName}.kt"
}

// 挂起函数，模拟协程中的网络请求
suspend fun performNetworkRequestAndSave(): String {
    return withContext(Dispatchers.IO) {
        try {
            println("发起网络请求...")
            val response = httpGet("https://httpbin.org/get")
            println("请求成功，响应长度: ${response.length} 字符")
            
            // 生成随机文件名
            val randomFileName = generateRandomKotlinFileName()
            println("生成的随机文件名: $randomFileName")
            
            // 将响应内容保存到随机命名的.kt文件中
            val file = File(randomFileName)
            file.writeText("// 网络请求响应数据\n\n")
            file.appendText("val response = \"\"\"\n")
            file.appendText(response)
            file.appendText("\n\"\"\"")
            
            println("响应已保存到文件: $randomFileName")
            
            // 创建另一个包含处理代码的Kotlin文件
            val codeFileName = generateRandomKotlinFileName()
            val codeContent = """
                |// 由协程网络请求生成的Kotlin代码
                |
                |data class ApiResponse(
                |    val url: String,
                |    val headers: Map<String, String>,
                |    val origin: String,
                |    val args: Map<String, String>
                |)
                |
                |// 网络请求响应数据
                |val responseJson = "$response"
                |
                |suspend fun processResponse(): ApiResponse? {
                |    return try {
                |        // 这里可以添加JSON解析逻辑
                |        println("处理响应数据...")
                |        // 模拟处理
                |        ApiResponse(
                |            url = "https://httpbin.org/get",
                |            headers = mapOf("User-Agent" to "Kotlin App"),
                |            origin = "generated",
                |            args = emptyMap()
                |        )
                |    } catch (e: Exception) {
                |        println("处理响应时出错: ${'$'}e")
                |        null
                |    }
                |}
            """.trimMargin()
            
            File(codeFileName).writeText(codeContent)
            println("Kotlin代码已保存到文件: $codeFileName")
            
            randomFileName
        } catch (e: Exception) {
            println("网络请求失败: ${e.message}")
            e.printStackTrace()
            throw e
        }
    }
}

fun main() = runBlocking {
    println("开始执行协程网络请求...")
    try {
        val fileName = performNetworkRequestAndSave()
        println("任务完成，文件已保存: $fileName")
    } catch (e: Exception) {
        println("执行失败: ${e.message}")
    }
}