import psycopg2
from psycopg2 import sql, Error

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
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
        
        print("Successfully connected to PostgreSQL")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection, cursor
        
    except Error as e:
        print(f"Error while connecting to PostgreSQL: {e}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection is closed")

# Example usage
if __name__ == "__main__":
    # Database connection parameters
    HOST = "localhost"  # Replace with your host
    DATABASE = "your_database"  # Replace with your database name
    USER = "your_username"  # Replace with your username
    PASSWORD = "your_password"  # Replace with your password
    PORT = 5432  # Default PostgreSQL port
    
    # Connect to PostgreSQL
    conn, cur = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn and cur:
        # Perform database operations here
        
        # Close connection
        close_connection(conn, cur)
