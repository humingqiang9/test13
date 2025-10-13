open System

// Функция для обработки списка чисел: вычисляет сумму квадратов четных чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x % 2 = 0)  // Фильтруем четные числа
    |> List.map (fun x -> x * x)         // Возводим в квадрат
    |> List.sum                          // Суммируем

[<EntryPoint>]
let main argv =
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10] // Пример списка чисел
    let result = processNumbers numbers
    printfn "Сумма квадратов четных чисел: %d" result

    // Генерация случайного имени файла
    let random = Random()
    let fileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

    // Запись результата в файл
    let outputContent = sprintf "Входной список: %A\nРезультат (сумма квадратов четных): %d" numbers result
    System.IO.File.WriteAllText(fileName, outputContent)

    printfn "Результат записан в файл: %s" fileName
    0 // Возвращаем код завершения