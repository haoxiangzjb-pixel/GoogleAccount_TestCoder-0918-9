#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local num=$1
    
    # Verifica se o argumento é um número válido
    if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$num' não é um número válido."
        return 1
    fi
    
    # Verifica se o número é par
    if [ $((num % 2)) -eq 0 ]; then
        echo "O número $num é PAR."
        return 0
    else
        echo "O número $num é ÍMPAR."
        return 1
    fi
}

# Se um argumento for passado, usa-o; caso contrário, mostra uso
if [ $# -eq 0 ]; then
    echo "Uso: $0 <número>"
    exit 1
fi

is_even "$1"
