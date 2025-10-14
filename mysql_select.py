import mysql.connector
from mysql.connector import Error
import random
import string

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    This is a template script; you will need to configure the connection details and the query itself.
    """
    connection = None
    try:
        # --- CONFIGURE THESE VALUES ---
        # Replace these with your actual database connection details
        host = 'localhost'  # e.g., 'localhost', '127.0.0.1', or a remote address
        database = 'your_database_name'
        user = 'your_username'
        password = 'your_password'
        port = 3306  # Default MySQL port
        select_query = "SELECT * FROM your_table_name LIMIT 10;"  # Modify your query here
        # ------------------------------

        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )

        if connection.is_connected():
            cursor = connection.cursor()
            cursor.execute(select_query)
            records = cursor.fetchall()

            print(f"Total number of rows: {cursor.rowcount}")
            print("\nPrinting each row:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed.")

if __name__ == "__main__":
    execute_select_query()
