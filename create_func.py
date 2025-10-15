import random
import string

def generate_random_filename(length=10, extension='.py'):
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + extension

def hello_world_func():
    print('Привет, мир!')

filename = generate_random_filename()
with open(filename, 'w', encoding='utf-8') as f:
    f.write('def hello_world_func():\n    print("Привет, мир!")\n\nhello_world_func()\n')

print(f'Функция сохранена в файл: {filename}')