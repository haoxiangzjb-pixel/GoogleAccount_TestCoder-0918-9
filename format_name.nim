import strutils, random, times, os

# Inicializar el generador de números aleatorios
randomize()

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let timestamp = int(epochTime() * 1000) # milisegundos desde epoch
  let randomNum = rand(1000000)
  return "nombre_formateado_" & $timestamp & "_" & $randomNum & ".txt"

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Convertir a mayúsculas la primera letra y minúsculas el resto
  let formattedFirstName = firstName.capitalizeAscii()
  let formattedLastName = lastName.capitalizeAscii()
  
  # Concatenar los nombres con un espacio
  return formattedFirstName & " " & formattedLastName

# Nombre completo de ejemplo
let firstName = "juan"
let lastName = "pÉrez"

# Formatear el nombre completo
let fullName = formatFullName(firstName, lastName)

# Generar un nombre de archivo aleatorio
let fileName = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(fileName, fullName)

echo "Nombre formateado: ", fullName
echo "Guardado en archivo: ", fileName