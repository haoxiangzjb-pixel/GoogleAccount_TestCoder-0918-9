# Crear un array de números desordenados
numeros = [5, 2, 9, 1, 7, 3, 8, 4, 6]

puts "Array original: #{numeros}"

# Ordenar el array
numeros_ordenados = numeros.sort

puts "Array ordenado: #{numeros_ordenados}"

# Generar un nombre de archivo aleatorio
nombre_archivo = "array_#{Random.rand(10000..99999)}.txt"

# Guardar el array ordenado en el archivo
File.write(nombre_archivo, numeros_ordenados.join("\n"))

puts "Array guardado en: #{nombre_archivo}"
