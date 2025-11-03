import random
import string
import time

def generar_nombre_aleatorio():
    """Genera un nombre de archivo aleatorio basado en la marca de tiempo y caracteres aleatorios."""
    timestamp = int(time.time())
    caracteres_aleatorios = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"vector_data_{timestamp}_{caracteres_aleatorios}.txt"

def main():
    # Crear un vector (lista en Python) y añadir elementos
    vector = []
    vector.append("Elemento 1")
    vector.append("Elemento 2")
    vector.append("Elemento 3")
    vector.append("Elemento 4")
    vector.append("Elemento 5")

    # Mostrar los elementos del vector
    print("Elementos del vector:")
    for index, elemento in enumerate(vector):
        print(f"{index}: {elemento}")

    # Generar un nombre de archivo aleatorio
    nombre_archivo = generar_nombre_aleatorio()

    # Guardar el contenido del vector en el archivo
    with open(nombre_archivo, 'w', encoding='utf-8') as archivo:
        for elemento in vector:
            archivo.write(f"{elemento}\n")

    print(f"\nVector guardado en el archivo: {nombre_archivo}")

if __name__ == "__main__":
    main()