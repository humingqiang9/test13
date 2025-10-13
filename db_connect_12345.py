import psycopg2
from psycopg2 import sql

def connect_to_db():
    """Connects to the PostgreSQL database."""
    try:
        # Connection parameters - replace with your actual database credentials
        connection_params = {
            'host': 'localhost',  # Or your database server address
            'database': 'your_database_name',
            'user': 'your_username',
            'password': 'your_password',
            'port': '5432'  # Default PostgreSQL port
        }

        connection = psycopg2.connect(**connection_params)
        print("Successfully connected to PostgreSQL database!")
        return connection

    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return None

def main():
    conn = connect_to_db()
    if conn:
        # Example: Execute a simple query
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")

        # Close connections
        cursor.close()
        conn.close()
        print("PostgreSQL connection is closed.")

if __name__ == "__main__":
    main()