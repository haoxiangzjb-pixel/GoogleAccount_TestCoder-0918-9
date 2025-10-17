import toml
import random
import string

# Define the app settings
app_settings = {
    "app": {
        "name": "MyApp",
        "version": "1.0.0",
        "debug": True
    },
    "database": {
        "host": "localhost",
        "port": 5432,
        "name": "myapp_db",
        "user": "db_user"
    },
    "server": {
        "host": "0.0.0.0",
        "port": 8000,
        "workers": 4
    }
}

# Generate a random filename with .toml extension
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.toml'
filepath = f'/workspace/{random_filename}'

# Write the configuration to the TOML file
with open(filepath, 'w') as f:
    toml.dump(app_settings, f)

print(f"Configuration saved to {filepath}")