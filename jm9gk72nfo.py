import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgresql(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Name of the database to connect to
        user: Database user name
        password: Password for the database user
        port: Database port number
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Attempt to establish a connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return None

def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a SQL query on the provided connection.
    
    Args:
        connection: Active PostgreSQL connection
        query: SQL query to execute
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            for row in results:
                print(row)
            return results
        else:
            # For INSERT, UPDATE, DELETE, etc., commit the transaction
            connection.commit()
            print("Query executed successfully.")
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()

def main():
    """Main function to demonstrate PostgreSQL connection."""
    print("PostgreSQL Connection Example")
    print("-" * 30)
    
    # Get database credentials from environment variables or use defaults
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "")
    db_port = os.getenv("DB_PORT", "5432")
    
    # Connect to the database
    conn = connect_to_postgresql(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Example query - you can modify this as needed
        execute_query(conn, "SELECT version();")
        
        # Close the connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish connection.")

if __name__ == "__main__":
    main()