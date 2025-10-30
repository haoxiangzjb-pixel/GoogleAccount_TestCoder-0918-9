import tomli_w
import datetime
import random
import string

# Criar um dicionário com o datetime atual
config_data = {
    "configuracao": {
        "timestamp": datetime.datetime.now()
    }
}

# Gerar um nome de arquivo aleatório
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".toml"

# Escrever o conteúdo no arquivo TOML
with open(random_filename, 'wb') as f:
    tomli_w.dump(config_data, f)

print(f"Arquivo TOML criado com nome: {random_filename}")
print(f"Conteúdo do arquivo:\n{tomli_w.dumps(config_data)}")