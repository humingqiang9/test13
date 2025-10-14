#!/usr/bin/env python3
"""
Скрипт для получения списка процессов и сохранения его в файл со случайным именем.
"""

import subprocess
import random
import string
import os


def generate_random_filename(prefix="processes_", suffix=".txt"):
    """Генерирует случайное имя файла с указанным префиксом и суффиксом."""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"{prefix}{random_part}{suffix}"


def get_processes():
    """Получает список процессов с помощью команды 'ps'."""
    try:
        # Выполняем команду 'ps aux' для получения списка всех процессов
        result = subprocess.run(['ps', 'aux'], capture_output=True, text=True, check=True)
        return result.stdout
    except subprocess.CalledProcessError as e:
        print(f"Ошибка при выполнении команды 'ps': {e}")
        return None
    except FileNotFoundError:
        print("Команда 'ps' не найдена. Этот скрипт работает в Unix-подобных системах.")
        return None


def save_to_file(content, directory="."):
    """Сохраняет содержимое в файл со случайным именем в указанной директории."""
    if content is None:
        print("Нет данных для сохранения.")
        return

    filename = generate_random_filename()
    filepath = os.path.join(directory, filename)

    try:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Список процессов успешно сохранен в файл: {filepath}")
    except IOError as e:
        print(f"Ошибка при записи в файл {filepath}: {e}")


if __name__ == "__main__":
    processes_info = get_processes()
    save_to_file(processes_info, "/workspace")