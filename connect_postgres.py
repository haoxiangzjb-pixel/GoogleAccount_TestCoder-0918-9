#!/usr/bin/env python3
"""
Script to connect to PostgreSQL using psycopg2.
"""

import psycopg2
from psycopg2 import Error

def connect_to_postgres():
    """Connect to a PostgreSQL database."""
    try:
        # Connect to the database
        connection = psycopg2.connect(
            user="your_username",
            password="your_password",
            host="localhost",
            port="5432",
            database="your_database"
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        record = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL: {record[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        print("Connection closed.")
        
    except (Exception, Error) as error:
        print(f"Error while connecting to PostgreSQL: {error}")

if __name__ == "__main__":
    connect_to_postgres()
