import random
import string

def process_numbers(numbers):
    """Функция для обработки списка чисел: фильтр положительных, возведение в квадрат, сортировка по убыванию."""
    return sorted([x**2 for x in numbers if x > 0], reverse=True)

def generate_random_filename():
    """Генерирует случайное имя файла."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"output_{random_string}.txt"

def main():
    # Входной список
    input_numbers = [1, -2, 3, 4, -5, 6, 7, -8, 9]
    print(f"Исходный список: {input_numbers}")

    # Обработка
    processed_numbers = process_numbers(input_numbers)
    print(f"Обработанный список: {processed_numbers}")

    # Сохранение в файл со случайным именем
    filename = generate_random_filename()
    with open(filename, 'w') as f:
        f.write("Обработанный список:\n")
        for num in processed_numbers:
            f.write(f"{num}\n")

    print(f"Результаты сохранены в файл: {filename}")

if __name__ == "__main__":
    main()