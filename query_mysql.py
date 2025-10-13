import mysql.connector
from mysql.connector import Error
import os
import uuid

def execute_select_query():
    """
    Connects to a MySQL database, executes a SELECT query, and handles the results.
    """
    connection = None
    cursor = None
    try:
        # Retrieve database credentials from environment variables for security
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        query = os.getenv('DB_QUERY', 'SELECT * FROM your_table LIMIT 5;')  # Default query

        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )

        if connection.is_connected():
            cursor = connection.cursor()
            cursor.execute(query)

            # Fetch all results
            records = cursor.fetchall()
            column_names = [i[0] for i in cursor.description] # Get column names

            print(f"Query executed successfully: '{query}'")
            print(f"Columns: {column_names}")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed.")

if __name__ == "__main__":
    execute_select_query()
