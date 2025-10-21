import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(8))
    return f"postgres_connect_{random_chars}.py"

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    success = connect_to_postgres()
    
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
        
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    print(f"This script could be saved with a random name like: {random_filename}")