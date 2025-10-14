-- Функция для объединения двух списков
myConcat :: [a] -> [a] -> [a]
myConcat xs ys = xs ++ ys

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3]
        list2 = [4, 5, 6]
        result = myConcat list1 list2
    print result  -- Выведет: [1,2,3,4,5,6]

    let str1 = "Hello, "
        str2 = "World!"
        strResult = myConcat str1 str2
    putStrLn strResult  -- Выведет: Hello, World!