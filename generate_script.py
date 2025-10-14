import sqlite3
import random
import string

# Generate a random Python filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Python script content to create a SQLite database and table
script_content = """import sqlite3

# Connect to a new SQLite database (or open an existing one)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a new table
cursor.execute('''CREATE TABLE IF NOT EXISTS users (
                    id INTEGER PRIMARY KEY,
                    name TEXT NOT NULL,
                    email TEXT UNIQUE NOT NULL
                )''')

# Commit the changes and close the connection
conn.commit()
conn.close()

print('Database and table created successfully!')
"""

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(random_filename)