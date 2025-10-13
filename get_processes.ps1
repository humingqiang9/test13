# Генерация случайного числа для имени файла
$randomNumber = Get-Random
$fileName = "processes_$randomNumber.txt"

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $fileName

Write-Output "Список процессов сохранен в файл: $fileName"