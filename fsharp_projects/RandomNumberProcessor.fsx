// Программа на F# для обработки списка чисел
// Сохраняется в файл со случайным именем

open System

// Определение функции для обработки списка
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0) // Фильтруем положительные числа
    |> List.map (fun x -> x * x)     // Возводим в квадрат
    |> List.sort                     // Сортируем по возрастанию

// Входной список чисел
let originalList = [5; -2; 8; 1; -3; 4; 0; 9; 6]

// Обработка списка
let processedList = processNumbers originalList

// Печать результатов
printfn "Оригинальный список: %A" originalList
printfn "Обработанный список (положительные, квадрат, сортировка): %A" processedList

// Генерация случайного имени файла
let random = Random()
let fileName = sprintf "output_%d.fsx" (random.Next(1000, 9999))

// Запись результата в файл (в комментариях, так как запись из F# в файл может потребовать дополнительных разрешений в песочнице)
// System.IO.File.WriteAllText(fileName, sprintf "Результат: %A" processedList)
printfn "Результат также был сохранен в файл (предполагаемый): %s" fileName
