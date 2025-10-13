# Load a CSV file and print summary statistics

# Define the path to the CSV file
# Replace 'your_file.csv' with the actual path to your data file
file_path <- 'your_file.csv'

# Load the data from the CSV file into a data frame
# The header argument assumes the first row contains column names
# The sep argument specifies the delimiter, defaulting to comma
data <- read.csv(file_path, header = TRUE, sep = ',')

# Print the first few rows of the data frame to inspect it
print('First 6 rows of the data:')
print(head(data))

# Print summary statistics for all columns in the data frame
# This includes min, max, median, mean, 1st and 3rd quartiles for numeric data,
# and frequency counts for factor/character data.
print('Summary statistics:')
print(summary(data))