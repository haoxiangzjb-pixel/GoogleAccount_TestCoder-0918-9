// Closure em Groovy para manipular coleções
// Este closure soma 10 a cada elemento da coleção
def somarDez = { numero -> numero + 10 }

// Exemplo de uso com uma lista
def numeros = [1, 2, 3, 4, 5]
def numerosComDezAMais = numeros.collect(somarDez)

println "Números originais: ${numeros}"
println "Números com 10 a mais: ${numerosComDezAMais}"

// Outro exemplo de closure que filtra números pares
def filtrarPares = { numero -> numero % 2 == 0 }
def pares = numeros.findAll(filtrarPares)

println "Números pares: ${pares}"

// Closure para dobrar o valor de cada elemento
def dobrar = { numero -> numero * 2 }
def numerosDobrados = numeros.collect(dobrar)

println "Números dobrados: ${numerosDobrados}"