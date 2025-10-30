#!/usr/bin/env groovy

// Variables para la interpolación
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"
def saldo = 1250.75

println "Ejemplos de cadenas interpoladas en Groovy:"
println ""

// Interpolación simple de variables
println "Hola, mi nombre es ${nombre} ${apellido}"
println "Tengo ${edad} años y vivo en ${ciudad}"

// Interpolación con expresiones
println "El doble de mi edad es ${edad * 2}"
println "Mi saldo es de ${saldo} euros"

// Interpolación con métodos
println "Mi nombre en mayúsculas es ${nombre.toUpperCase()}"

// Uso de cadenas multilínea con interpolación
def mensaje = """
Datos del usuario:
  - Nombre: ${nombre}
  - Apellido: ${apellido}
  - Edad: ${edad}
  - Ciudad: ${ciudad}
  - Saldo: ${saldo}
"""

println mensaje

// Interpolación en cadenas con comillas simples (no se interpola)
println "Cadena con comillas simples (sin interpolación): ${nombre}"
println 'Cadena con comillas simples (realmente sin interpolación): ${nombre}'

// Interpolación con operaciones complejas
def productos = ["manzana", "pera", "naranja"]
println "Tengo ${productos.size()} productos en la lista: ${productos.join(', ')}"
