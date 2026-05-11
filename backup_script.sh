#!/bin/bash

# Скрипт для создания резервной копии файла со случайным именем

# Проверка наличия аргумента
if [ $# -eq 0 ]; then
    echo "Ошибка: Не указан файл для резервного копирования."
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Получение имени файла из аргумента
SOURCE_FILE="$1"

# Проверка существования файла
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Ошибка: Файл '$SOURCE_FILE' не найден."
    exit 1
fi

# Генерация случайного имени для резервной копии
RANDOM_NAME=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 8 | head -n 1)
BACKUP_FILE="${SOURCE_FILE}.backup.${RANDOM_NAME}"

# Создание резервной копии
cp "$SOURCE_FILE" "$BACKUP_FILE"

# Проверка успешности копирования
if [ $? -eq 0 ]; then
    echo "Резервная копия успешно создана: $BACKUP_FILE"
else
    echo "Ошибка при создании резервной копии."
    exit 1
fi
