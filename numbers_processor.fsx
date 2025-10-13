// Список чисел для обработки
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Функция для вычисления квадрата числа
let square x = x * x

// Функция для фильтрации четных чисел
let isEven x = x % 2 = 0

// Обработка списка: фильтруем четные, затем вычисляем квадраты
let processedNumbers = numbers |> List.filter isEven |> List.map square

// Вывод результата в консоль
printfn "Оригинальный список: %A" numbers
printfn "Четные числа, возведенные в квадрат: %A" processedNumbers

// Сохранение результата в строку
let resultString = sprintf "Оригинальный список: %A\r\nЧетные числа, возведенные в квадрат: %A" numbers processedNumbers

// Путь к файлу (предполагается, что имя файла генерируется снаружи скрипта)
let fileName = "output_20231027_1500.fsx"
let filePath = sprintf "/workspace/%s" fileName

// Запись результата в файл
System.IO.File.WriteAllText(filePath, resultString)
printfn "Результаты сохранены в файл: %s" filePath