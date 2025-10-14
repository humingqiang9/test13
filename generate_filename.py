import uuid
import sys

# Генерируем UUID4 и приводим к нижнему регистру
unique_filename = str(uuid.uuid4()).lower() + '.json'

# Выводим имя файла в stdout
print(unique_filename)