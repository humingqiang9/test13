import psycopg2
from psycopg2 import sql

def connect_to_db():
    """
    Connects to a PostgreSQL database using psycopg2.

    Make sure to replace the connection parameters with your actual database details.
    """
    try:
        # Connection parameters - replace these with your actual database details
        connection = psycopg2.connect(
            host="localhost",      # e.g., localhost, or an IP address
            database="your_db_name",
            user="your_username",
            password="your_password",
            port=5432              # default PostgreSQL port
        )

        cursor = connection.cursor()

        # Example query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database. Version: {db_version[0]}")

        # Close the cursor and connection
        cursor.close()
        connection.close()

        return True

    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False
    except psycopg2.Error as e:
        print(f"An error occurred: {e}")
        return False

if __name__ == "__main__":
    connect_to_db()