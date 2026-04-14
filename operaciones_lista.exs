# Crear una lista de números del 1 al 20
lista = Enum.to_list(1..20)
IO.puts("Lista original: #{inspect(lista)}")

# Filtrar los números pares
pares = Enum.filter(lista, fn x -> rem(x, 2) == 0 end)
IO.puts("Números pares: #{inspect(pares)}")

# Mapear los números pares multiplicándolos por 2
resultado = Enum.map(pares, fn x -> x * 2 end)
IO.puts("Pares multiplicados por 2: #{inspect(resultado)}")

# Generar un nombre de archivo aleatorio
nombre_archivo = "resultado_#{:rand.uniform(99999)}.txt"

# Guardar el resultado en el archivo
contenido = "Resultado de operaciones:\n#{inspect(resultado)}\n"
File.write!(nombre_archivo, contenido)

IO.puts("Resultado guardado en: #{nombre_archivo}")
