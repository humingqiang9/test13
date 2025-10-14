import sqlite3
import random
import string

# Generate a random table name
def random_table_name():
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

# Script to create a SQLite table
def create_table():
    # Connect to a new or existing database file
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()

    table_name = random_table_name()

    # Create a sample table with id, name, and email columns
    create_table_sql = f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE
    );
    '''
    cursor.execute(create_table_sql)
    print(f"Table '{table_name}' created successfully in 'example.db'.")

    # Commit changes and close the connection
    conn.commit()
    conn.close()

if __name__ == "__main__":
    create_table()
