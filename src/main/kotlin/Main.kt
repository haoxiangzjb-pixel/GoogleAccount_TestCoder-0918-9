import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

suspend fun main() {
    // 创建HTTP客户端
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 30000
        }
    }

    try {
        // 发起网络请求
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin App")
        }
        
        val responseBody = response.bodyAsText()
        println("请求成功，响应长度: ${responseBody.length} 字符")
        
        // 生成随机文件名
        val randomFileName = generateRandomKotlinFileName()
        println("生成的随机文件名: $randomFileName")
        
        // 将响应内容保存到随机命名的.kt文件中
        val file = File(randomFileName)
        file.writeText("// 网络请求响应数据\n\n")
        file.appendText("val response = \"\"\"\n")
        file.appendText(responseBody)
        file.appendText("\n\"\"\"")
        
        println("响应已保存到文件: $randomFileName")
        
        // 也可以保存为包含Kotlin代码的文件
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
            |val responseJson = "$responseBody"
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
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}

fun generateRandomKotlinFileName(): String {
    val letters = ('a'..'z') + ('A'..'Z')
    val numbers = ('0'..'9')
    val chars = letters + numbers
    
    val randomName = (1..10)
        .map { chars.random() }
        .joinToString("")
    
    return "${randomName}.kt"
}