import psycopg2
from psycopg2 import sql

def connect_to_db():
  """Connects to the PostgreSQL database server."""
  conn = None
  try:
    print('Connecting to the PostgreSQL database...')
    # Replace these connection parameters with your actual database credentials
    conn = psycopg2.connect(
      host="localhost",      # e.g., "localhost", "127.0.0.1", or your server's address
      database="your_db_name", # Replace with your database name
      user="your_username",    # Replace with your database username
      password="your_password" # Replace with your database password
    )

    cur = conn.cursor()
    # Execute a simple query
    cur.execute('SELECT version()')

    db_version = cur.fetchone()
    print(f"PostgreSQL database version: {db_version}")

    # Close the cursor
    cur.close()
  except (Exception, psycopg2.DatabaseError) as error:
    print(error)
  finally:
    # Close the connection
    if conn is not None:
      conn.close()
      print('Database connection closed.')

if __name__ == '__main__':
  connect_to_db()