#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local num=$1
    
    # Verifica se o argumento é um número válido
    if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: Por favor, forneça um número inteiro válido."
        return 1
    fi
    
    # Verifica se o número é par usando o operador módulo
    if [ $((num % 2)) -eq 0 ]; then
        echo "O número $num é PAR."
        return 0
    else
        echo "O número $num é ÍMPAR."
        return 0
    fi
}

# Se o script for executado diretamente (não sourced), verifica o argumento passado
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    if [ $# -eq 0 ]; then
        echo "Uso: $0 <numero>"
        echo "Ou source este arquivo e use: is_even <numero>"
        exit 1
    fi
    
    is_even "$1"
fi
