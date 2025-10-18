import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgresql(
    host: str = "localhost",
    port: int = 5432,
    database: str = "postgres",
    user: str = "postgres",
    password: str = None
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: PostgreSQL server host
        port: PostgreSQL server port
        database: Database name to connect to
        user: Username for authentication
        password: Password for authentication (can be provided via PGPASSWORD environment variable)
    
    Returns:
        Connection object if successful, None otherwise
    """
    # Use password from environment variable if not provided
    if password is None:
        password = os.getenv("PGPASSWORD", "")
    
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            port=port,
            database=database,
            user=user,
            password=password
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    """
    Main function to demonstrate PostgreSQL connection.
    """
    # Example connection parameters
    # You can modify these or set environment variables
    conn = connect_to_postgresql(
        host=os.getenv("PGHOST", "localhost"),
        port=int(os.getenv("PGPORT", "5432")),
        database=os.getenv("PGDATABASE", "postgres"),
        user=os.getenv("PGUSER", "postgres"),
        password=os.getenv("PGPASSWORD")  # Usually set as environment variable
    )
    
    if conn:
        try:
            # Create a cursor object
            cursor = conn.cursor()
            
            # Execute a simple query
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL version: {db_version[0]}")
            
            # Close cursor and connection
            cursor.close()
            conn.close()
            print("Connection closed.")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if conn:
                conn.close()
        except Exception as e:
            print(f"Unexpected error: {e}")
            if conn:
                conn.close()
    else:
        print("Failed to establish connection.")

if __name__ == "__main__":
    main()