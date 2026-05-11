#!/usr/bin/env python3
"""
MySQL SELECT Query Executor

This script connects to a MySQL database and executes a SELECT query.
Update the configuration variables below with your MySQL credentials.
"""

import mysql.connector
from mysql.connector import Error

# ==================== CONFIGURATION ====================
DB_HOST = "localhost"
DB_NAME = "your_database_name"
DB_USER = "your_username"
DB_PASSWORD = "your_password"

# The SELECT query to execute
SELECT_QUERY = """
SELECT * FROM your_table_name
LIMIT 10;
"""
# =======================================================


def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query.
    
    Returns:
        list: Query results as a list of tuples, or None if an error occurred.
    """
    connection = None
    cursor = None
    
    try:
        # Establish database connection
        connection = mysql.connector.connect(
            host=DB_HOST,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {DB_NAME}")
            
            # Create cursor and execute query
            cursor = connection.cursor()
            cursor.execute(SELECT_QUERY)
            
            # Fetch all results
            results = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            
            # Display results
            print(f"\nQuery executed successfully!")
            print(f"Columns: {', '.join(column_names)}")
            print(f"Rows returned: {len(results)}\n")
            print("-" * 60)
            
            for row in results:
                print(row)
            
            print("-" * 60)
            
            return results
            
    except Error as e:
        print(f"MySQL Error: {e}")
        return None
    except Exception as e:
        print(f"Error: {e}")
        return None
    finally:
        # Close cursor and connection
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("\nDatabase connection closed.")


if __name__ == "__main__":
    execute_select_query()
