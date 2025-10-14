open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0)  // Оставить только положительные
    |> List.map (fun x -> x * x)     // Возвести в квадрат
    |> List.sortDescending         // Отсортировать по убыванию

[<EntryPoint>]
let main argv =
    let inputNumbers = [1; -2; 3; 4; -5; 6; 7; -8; 9]
    printfn "Исходный список: %A" inputNumbers
    let processedNumbers = processNumbers inputNumbers
    printfn "Обработанный список: %A" processedNumbers

    // Сохранение в файл со случайным именем
    let fileName = sprintf "output_%d.txt" (DateTime.Now.Ticks % 100000000L)
    use file = new System.IO.StreamWriter(fileName)
    file.WriteLine("Обработанный список:")
    processedNumbers |> List.iter (fun x -> file.WriteLine(x.ToString()))
    file.Close()

    printfn "Результаты сохранены в файл: %s" fileName
    0 // Возврат кода выхода