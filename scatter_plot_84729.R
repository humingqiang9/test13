# Script to create a scatter plot and save it as a PNG file

# Generate some random data
set.seed(42)  # For reproducible results
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Create a data frame
df <- data.frame(x = x, y = y)

# Define the output file name
output_file <- "scatter_plot_output.png"

# Open a PNG device
png(filename = output_file, width = 800, height = 600)

# Create the scatter plot
plot(df$x, df$y,
     main = "Scatter Plot of Random Data",
     xlab = "X Variable",
     ylab = "Y Variable",
     pch = 19, # Solid circles
     col = "blue"
)

# Close the PNG device to save the file
dev.off()

cat("Scatter plot saved to:", output_file, "\n")