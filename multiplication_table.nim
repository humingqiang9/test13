# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int) =
  ## Выводит таблицу умножения размером size x size
  # Выводим заголовок
  stdout.write "   |"
  for j in 1..size:
    stdout.write align($j, 4)
  stdout.write "\n"
  stdout.write "---+" & repeat("-", size * 4) & "\n"

  # Выводим строки таблицы
  for i in 1..size:
    stdout.write align($i, 3) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    stdout.write "\n"

# Пример использования
printMultiplicationTable(10)