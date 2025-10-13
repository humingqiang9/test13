import mysql.connector
from mysql.connector import Error
import uuid

def execute_select_query():
    """Connects to MySQL and executes a SELECT query."""
    connection = None
    try:
        # Replace these with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',          # e.g., 'localhost' or an IP address
            database='your_database',  # your database name
            user='your_username',      # your MySQL username
            password='your_password'   # your MySQL password
        )

        if connection.is_connected():
            cursor = connection.cursor()
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table LIMIT 5;"
            cursor.execute(select_query)
            records = cursor.fetchall()

            print(f"Total number of rows: {cursor.rowcount}")
            print("Query Results:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()