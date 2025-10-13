# R script to create a bar plot
# Define the data
categories <- c("A", "B", "C", "D")
values <- c(23, 45, 56, 78)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# Optionally, save the plot to a file
# png("bar_plot.png")
# barplot(values, 
#         names.arg = categories,
#         main = "Simple Bar Plot",
#         xlab = "Categories",
#         ylab = "Values",
#         col = "skyblue",
#         border = "black")
# dev.off()