# Создание случайных данных
set.seed(42) # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)

# Создание диаграммы рассеяния с помощью базовой функции plot
plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis")

# Сохранение диаграммы в файл PDF с именем, соответствующим имени скрипта
pdf("bjb8EHJZHa.pdf", width = 8, height = 6)
plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis")
dev.off()