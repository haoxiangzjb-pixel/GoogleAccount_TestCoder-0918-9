#!/bin/bash

# Script para simular la generación de un archivo con nombre aleatorio que contiene la IP pública
# En una implementación real de Terraform, esto se haría con los recursos definidos en los archivos .tf

# Generar un nombre de archivo aleatorio de 10 caracteres
random_filename=$(openssl rand -hex 5)

# IP pública de ejemplo (en una implementación real, esto vendría de la salida de Terraform)
public_ip="203.0.113.42"

# Crear el archivo con la IP pública
echo "$public_ip" > "${random_filename}.txt"

echo "Archivo generado: ${random_filename}.txt"
echo "Contenido: $public_ip"
echo "Salida de Terraform simulada: IP pública guardada en archivo con nombre aleatorio"