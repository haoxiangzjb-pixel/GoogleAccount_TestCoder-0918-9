#!/usr/bin/env python3
"""
Simulação do uso de match com enums em Rust usando Python.

Este script demonstra como o conceito de pattern matching com enums em Rust
pode ser simulado em Python, apesar de não termos exatamente os mesmos recursos.
"""

from enum import Enum
from dataclasses import dataclass
from typing import Union

# Simulando um enum Rust com diferentes tipos de dados associados
class TipoMensagem(Enum):
    SAIR = "sair"
    MOVER = "mover"
    ESCREVER = "escrever"
    MUDAR_COR = "mudar_cor"

# Usando Union e dataclasses para simular tipos associados aos enums
@dataclass
class Mover:
    x: int
    y: int

@dataclass
class Escrever:
    texto: str

@dataclass
class MudarCor:
    r: int
    g: int
    b: int

# Tipo que simula o enum Rust
Mensagem = Union[TipoMensagem, Mover, Escrever, MudarCor]

def exemplo_match_simulado(mensagem: Mensagem):
    """
    Função que simula o comportamento do match em Rust para diferentes valores de enum.
    """
    if isinstance(mensagem, TipoMensagem):
        if mensagem == TipoMensagem.SAIR:
            print("Recebida mensagem para sair")
    elif isinstance(mensagem, Mover):
        print(f"Movendo para posição x: {mensagem.x}, y: {mensagem.y}")
    elif isinstance(mensagem, Escrever):
        print(f"Escrevendo texto: '{mensagem.texto}'")
    elif isinstance(mensagem, MudarCor):
        print(f"Mudando cor para RGB({mensagem.r}, {mensagem.g}, {mensagem.b})")
    else:
        print("Tipo de mensagem desconhecido")

def main():
    # Exemplos de uso com diferentes "valores de enum"
    mensagem1 = TipoMensagem.SAIR
    mensagem2 = Mover(x=10, y=20)
    mensagem3 = Escrever(texto="Olá, Rust!")
    mensagem4 = MudarCor(r=255, g=128, b=0)

    print("Exemplo de uso do match com enum (simulado) em Python:\n")
    
    exemplo_match_simulado(mensagem1)
    exemplo_match_simulado(mensagem2)
    exemplo_match_simulado(mensagem3)
    exemplo_match_simulado(mensagem4)
    
    print("\nTodos os possíveis valores do enum foram tratados com segurança!")

if __name__ == "__main__":
    main()