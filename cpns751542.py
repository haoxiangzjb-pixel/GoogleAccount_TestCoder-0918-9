#!/usr/bin/env python3
"""
Script to execute a SELECT query on MySQL.
"""

import mysql.connector
from mysql.connector import Error


def execute_select_query(host, database, user, password, query):
    """
    Execute a SELECT query on MySQL and return the results.
    
    Args:
        host: MySQL server host
        database: Database name
        user: MySQL username
        password: MySQL password
        query: SELECT query to execute
    
    Returns:
        List of tuples containing the query results
    """
    connection = None
    cursor = None
    
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute the SELECT query
            cursor.execute(query)
            
            # Fetch all results
            results = cursor.fetchall()
            
            return results
            
    except Error as e:
        print(f"Error connecting to MySQL: {e}")
        return None
        
    finally:
        # Close cursor and connection
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()


if __name__ == "__main__":
    # Configuration - Update these values with your MySQL credentials
    HOST = "localhost"
    DATABASE = "your_database"
    USER = "your_username"
    PASSWORD = "your_password"
    
    # Example SELECT query - Modify as needed
    QUERY = "SELECT * FROM your_table LIMIT 10"
    
    # Execute the query
    results = execute_select_query(HOST, DATABASE, USER, PASSWORD, QUERY)
    
    # Display results
    if results:
        print("Query Results:")
        for row in results:
            print(row)
    else:
        print("No results found or error occurred.")
