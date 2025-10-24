import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these should be configured according to your setup
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None, None
    except Exception as e:
        print(f"Unexpected error: {e}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    try:
        if cursor:
            cursor.close()
        if connection:
            connection.close()
        print("PostgreSQL connection closed.")
    except Exception as e:
        print(f"Error closing connection: {e}")

def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Connecting to PostgreSQL...")
    
    connection, cursor = connect_to_postgres()
    
    if connection and cursor:
        # Perform database operations here
        # For example:
        # cursor.execute("SELECT * FROM your_table;")
        # results = cursor.fetchall()
        # print(results)
        
        close_connection(connection, cursor)
    else:
        print("Failed to establish connection. Exiting.")
        sys.exit(1)

if __name__ == "__main__":
    main()