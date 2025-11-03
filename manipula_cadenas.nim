import strutils, random, times, os

# Inicializar el generador de números aleatorios
randomize()

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let timestamp = int(epochTime() * 1000) # milisegundos desde epoch
  let randomNum = rand(1000000)
  return "nombre_formateado_" & $timestamp & "_" & $randomNum & ".txt"

# Función para formatear el nombre completo de diferentes maneras
proc formatFullName(firstName, lastName: string): tuple[standard, upper, lower, camel: string] =
  # Formato estándar: primera letra mayúscula
  let formattedFirstName = firstName.capitalizeAscii()
  let formattedLastName = lastName.capitalizeAscii()
  
  # Formatos adicionales
  let fullName = formattedFirstName & " " & formattedLastName
  let fullNameUpper = fullName.toUpperAscii()
  let fullNameLower = fullName.toLowerAscii()
  let fullNameCamel = firstName.toLowerAscii().capitalizeAscii() & " " & lastName.toLowerAscii().capitalizeAscii()
  
  return (fullName, fullNameUpper, fullNameLower, fullNameCamel)

# Nombre completo de ejemplo
let firstName = "maría"
let lastName = "gONZÁLEZ"

# Formatear el nombre completo en diferentes estilos
let formattedNames = formatFullName(firstName, lastName)

# Generar un nombre de archivo aleatorio
let fileName = generateRandomFileName()

# Crear contenido con diferentes formatos
var content = "Nombre formateado (Estándar): " & formattedNames.standard & "\n"
content.add("Nombre formateado (Mayúsculas): " & formattedNames.upper & "\n")
content.add("Nombre formateado (Minúsculas): " & formattedNames.lower & "\n")
content.add("Nombre formateado (CamelCase): " & formattedNames.camel & "\n")

# Guardar los nombres formateados en el archivo
writeFile(fileName, content)

echo "Nombres formateados guardados en archivo: ", fileName
echo "\nContenido del archivo:"
echo content