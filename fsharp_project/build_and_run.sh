#!/bin/bash

# Проверяем, установлен ли dotnet
if ! command -v dotnet &> /dev/null
then
    echo "Ошибка: .NET SDK не найден. Пожалуйста, установите .NET SDK."
    exit 1
fi

echo "Компиляция и запуск F# проекта..."
dotnet run