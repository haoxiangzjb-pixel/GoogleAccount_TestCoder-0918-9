"""
Python script to connect to PostgreSQL using psycopg2
"""
import psycopg2
from psycopg2 import sql

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): Password for the user
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        result: Query result or None if error occurred
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            result = cursor.fetchall()
            return result
        else:
            # For non-SELECT queries (INSERT, UPDATE, DELETE)
            connection.commit()
            print("Query executed successfully")
            return None
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None

def main():
    # Database connection parameters
    # These should be changed to match your actual database configuration
    DB_HOST = "localhost"
    DB_NAME = "your_database_name"
    DB_USER = "your_username"
    DB_PASSWORD = "your_password"
    DB_PORT = 5432

    # Connect to PostgreSQL
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    if conn:
        # Example: Execute a simple query
        result = execute_query(conn, "SELECT version();")
        if result:
            print("PostgreSQL version:", result[0][0])
        
        # Close the connection
        conn.close()
        print("Connection closed")

if __name__ == "__main__":
    main()