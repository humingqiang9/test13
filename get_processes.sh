#!/bin/bash

# Генерация случайного числа для имени файла
random_number=$(shuf -i 1-10000 -n 1)
file_name="processes_${random_number}.txt"

# Получение списка процессов и сохранение в файл
ps aux > "$file_name"

echo "Список процессов сохранен в файл: $file_name"