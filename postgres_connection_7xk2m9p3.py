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
            host="localhost",          # Host address
            database="your_database",  # Database name
            user="your_username",      # Username
            password="your_password",  # Password
            port="5432"               # Port number
        )
        
        print("Successfully connected to PostgreSQL!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

def connect_with_params(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL with custom parameters
    """
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print(f"Successfully connected to {database} on {host}:{port}")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT current_database();")
        db_name = cursor.fetchone()
        print(f"Connected to database: {db_name[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    
    # Option 1: Using default parameters
    success = connect_to_postgres()
    
    if not success:
        print("\nTrying with custom parameters...")
        # Option 2: Using custom parameters (replace with your actual credentials)
        # connect_with_params("localhost", "mydb", "myuser", "mypassword", 5432)