#!/usr/bin/env python3
"""
Script para criar um arquivo TOML com valores datetime marcando o tempo de configuração.
O arquivo é salvo com um nome aleatório.
"""

import datetime
import random
import string
from pathlib import Path


def generate_random_filename(length=8, extension=".toml"):
    """Gera um nome de arquivo aleatório."""
    chars = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(chars) for _ in range(length))
    return f"{random_name}{extension}"


def create_config_toml():
    """Cria conteúdo TOML com timestamps de configuração."""
    now = datetime.datetime.now()
    
    # Formata o datetime no formato ISO 8601 que é suportado por TOML
    timestamp_iso = now.isoformat()
    
    # Conteúdo TOML com valores datetime
    toml_content = f"""# Arquivo de configuração gerado automaticamente
# Tempo de configuração: {timestamp_iso}

[config]
# Timestamp completo no formato ISO 8601
created_at = {timestamp_iso!r}
updated_at = {timestamp_iso!r}

# Componentes individuais do datetime
[config.datetime_components]
year = {now.year}
month = {now.month}
day = {now.day}
hour = {now.hour}
minute = {now.minute}
second = {now.second}
microsecond = {now.microsecond}

# Informações adicionais
[metadata]
generator = "datetime_toml_generator"
version = "1.0"
timezone = "UTC"
"""
    
    return toml_content


def main():
    # Gera nome aleatório para o arquivo
    filename = generate_random_filename()
    filepath = Path("/workspace") / filename
    
    # Cria o conteúdo TOML
    toml_content = create_config_toml()
    
    # Salva o arquivo
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(toml_content)
    
    print(f"Arquivo TOML criado com sucesso: {filepath}")
    print(f"Nome do arquivo: {filename}")
    print("\nConteúdo do arquivo:")
    print("-" * 50)
    print(toml_content)


if __name__ == "__main__":
    main()
