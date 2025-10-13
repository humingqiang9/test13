# Генерация случайных данных
set.seed(42) # Для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Создание случайного имени файла
random_name <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("/workspace/", random_name, ".png")

# Сохранение диаграммы рассеяния в файл
png(filename, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")
abline(lm(y ~ x), col = "red") # Добавление линии регрессии
dev.off()

cat("График сохранен в файл:", filename, "\n")