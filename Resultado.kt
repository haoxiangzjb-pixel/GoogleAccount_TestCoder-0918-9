/**
 * Outra classe selada para representar estados/resultados
 */
sealed class Resultado<out T> {
    data class Sucesso<out T>(val valor: T) : Resultado<T>()
    data class Falha(val erro: String) : Resultado<Nothing>()
    object Carregando : Resultado<Nothing>()
    
    // Exemplo de função que pode retornar diferentes estados
    companion object {
        fun <T> sucesso(valor: T): Resultado<T> = Sucesso(valor)
        fun falha(erro: String): Resultado<Nothing> = Falha(erro)
        fun carregando(): Resultado<Nothing> = Carregando
    }
}

// Exemplo de uso
fun main() {
    val resultado: Resultado<String> = Resultado.sucesso("Dados carregados")
    
    when (resultado) {
        is Resultado.Sucesso -> println("Sucesso: ${resultado.valor}")
        is Resultado.Falha -> println("Falha: ${resultado.erro}")
        is Resultado.Carregando -> println("Carregando...")
    }
}