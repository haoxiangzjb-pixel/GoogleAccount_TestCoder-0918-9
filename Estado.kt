/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    
    data class ComDado<T>(val dado: T) : Estado()
    data class ComErro(val mensagem: String) : Estado()
}

// Exemplo de uso
fun main() {
    val estado: Estado = Estado.Sucesso
    
    when (estado) {
        is Estado.Carregando -> println("Carregando...")
        is Estado.Sucesso -> println("Operação bem-sucedida!")
        is Estado.Erro -> println("Ocorreu um erro!")
        is Estado.ComDado<*> -> println("Recebido dado: ${estado.dado}")
        is Estado.ComErro -> println("Erro: ${estado.mensagem}")
    }
}