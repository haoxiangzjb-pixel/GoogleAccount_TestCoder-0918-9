import random
from datetime import datetime

# Generar nombre de archivo aleatorio
file_name = f"archivo_{random.randint(1, 10000):04d}.txt"

# Variables para usar en las cadenas interpoladas
nombre = "Usuario"
mensaje = "Hola desde Python (equivalente a Groovy)"
numero = 42

# Cadena interpolada (f-string - equivalente a GString en Groovy)
contenido = f"""
=== Contenido Interpolado ===
Nombre: {nombre}
Mensaje: {mensaje}
Número: {numero}

Operaciones:
- Suma: {5 + 3}
- Multiplicación: {numero * 2}
- Texto transformado: {nombre.upper()}

Fecha actual: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
"""

# Guardar en archivo
with open(file_name, 'w', encoding='utf-8') as f:
    f.write(contenido)

print(f"Archivo guardado: {file_name}")
print("Contenido:")
print(contenido)
