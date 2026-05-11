package main

import (
"fmt"
"math/rand"
"os"
"time"
)

func main() {
// Inicializar generador de números aleatorios
rand.Seed(time.Now().UnixNano())

// Crear un slice vacío
numeros := []int{}

// Agregar elementos al slice
numeros = append(numeros, 10)
numeros = append(numeros, 20)
numeros = append(numeros, 30)
numeros = append(numeros, 40)
numeros = append(numeros, 50)

// Generar nombre de archivo aleatorio
nombreArchivo := fmt.Sprintf("archivo_%d.txt", rand.Intn(100000))

// Convertir el slice a string para guardar
contenido := ""
for _, num := range numeros {
contenido += fmt.Sprintf("%d\n", num)
}

// Guardar en archivo
err := os.WriteFile(nombreArchivo, []byte(contenido), 0644)
if err != nil {
fmt.Println("Error al guardar el archivo:", err)
return
}

fmt.Printf("Slice guardado exitosamente en: %s\n", nombreArchivo)
fmt.Printf("Contenido del slice: %v\n", numeros)
}
