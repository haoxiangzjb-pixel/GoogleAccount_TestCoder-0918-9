#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    try:
        # Database connection parameters
        # These can be modified or set through environment variables
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'testdb')
        user = os.getenv('DB_USER', 'root')
        password = os.getenv('DB_PASSWORD', 'password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query - this is an example query
            # Replace with your actual table and query
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch results
            records = cursor.fetchall()
            
            # Print column names
            column_names = [i[0] for i in cursor.description]
            print("Column names:", column_names)
            
            # Print results
            print(f"Total number of rows: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")


if __name__ == "__main__":
    connect_and_query()