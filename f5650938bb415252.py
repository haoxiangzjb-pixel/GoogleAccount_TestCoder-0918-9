#!/usr/bin/env python3
"""
MySQL SELECT Query Executor

This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error


def execute_select_query(host, database, user, password, query):
    """
    Execute a SELECT query on a MySQL database.

    Args:
        host (str): MySQL server hostname or IP address
        database (str): Database name
        user (str): MySQL username
        password (str): MySQL password
        query (str): SELECT query to execute

    Returns:
        list: List of tuples containing the query results
    """
    connection = None
    cursor = None

    try:
        # Establish connection to MySQL database
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )

        if connection.is_connected():
            print(f"Connected to MySQL database '{database}' on {host}")

            # Create cursor object
            cursor = connection.cursor()

            # Execute the SELECT query
            cursor.execute(query)

            # Fetch all results
            results = cursor.fetchall()

            # Get column names
            column_names = [desc[0] for desc in cursor.description] if cursor.description else []

            # Print results
            print(f"\nQuery: {query}")
            print(f"\nResults ({len(results)} rows):")

            if column_names:
                print("Columns:", " | ".join(column_names))
                print("-" * 80)

            for row in results:
                print(row)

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
            print("\nMySQL connection closed.")


if __name__ == "__main__":
    # Configuration - Update these values with your MySQL credentials
    DB_HOST = "localhost"
    DB_NAME = "your_database_name"
    DB_USER = "your_username"
    DB_PASSWORD = "your_password"

    # Example SELECT query - Modify this query as needed
    SELECT_QUERY = "SELECT * FROM your_table_name LIMIT 10"

    # Execute the query
    results = execute_select_query(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, SELECT_QUERY)

    if results:
        print(f"\nSuccessfully retrieved {len(results)} rows.")
