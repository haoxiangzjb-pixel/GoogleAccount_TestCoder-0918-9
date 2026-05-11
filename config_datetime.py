#!/usr/bin/env python3
"""
Script que cria um arquivo TOML com valores datetime para marcar tempo de configuração.
O arquivo é salvo com um nome aleatório.
"""

import random
import string
from datetime import datetime
from pathlib import Path


def generate_random_filename(length: int = 8, extension: str = ".toml") -> str:
    """Gera um nome de arquivo aleatório."""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{random_chars}{extension}"


def create_config_toml() -> str:
    """Cria conteúdo TOML com timestamps de configuração."""
    now = datetime.now()
    
    toml_content = f"""# Arquivo de configuração gerado automaticamente
# Tempo de configuração marcado com valores datetime

[config]
criado_em = {now.isoformat()}
ano = {now.year}
mes = {now.month}
dia = {now.day}
hora = {now.hour}
minuto = {now.minute}
segundo = {now.second}

[metadata]
versao = "1.0"
ambiente = "producao"
ativo = true
"""
    return toml_content


def main():
    # Gera nome aleatório para o arquivo
    filename = generate_random_filename()
    
    # Cria o conteúdo TOML
    toml_content = create_config_toml()
    
    # Salva o arquivo
    filepath = Path(filename)
    filepath.write_text(toml_content, encoding="utf-8")
    
    print(f"Arquivo TOML criado com sucesso: {filename}")
    print(f"Caminho completo: {filepath.absolute()}")
    print("\nConteúdo do arquivo:")
    print("-" * 40)
    print(toml_content)


if __name__ == "__main__":
    main()
