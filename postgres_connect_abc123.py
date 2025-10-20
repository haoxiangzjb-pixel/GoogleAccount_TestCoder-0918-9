#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os
from typing import Optional


def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: PostgreSQL server host
        database: Database name
        user: Username
        password: Password
        port: Port number
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Create connection string
        connection_string = f"host={host} dbname={database} user={user} password={password} port={port}"
        
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL!")
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return None


def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a SQL query on the given connection
    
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
        else:
            # For other queries, commit the transaction
            connection.commit()
            print("Query executed successfully")
            
        cursor.close()
        
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        connection.rollback()


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Connecting to PostgreSQL...")
    
    # You can set environment variables for security
    host = os.getenv("POSTGRES_HOST", "localhost")
    database = os.getenv("POSTGRES_DB", "postgres")
    user = os.getenv("POSTGRES_USER", "postgres")
    password = os.getenv("POSTGRES_PASSWORD", "password")
    port = int(os.getenv("POSTGRES_PORT", "5432"))
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        # Example: Execute a simple query
        execute_query(conn, "SELECT version();")
        
        # Close the connection
        conn.close()
        print("PostgreSQL connection closed")


if __name__ == "__main__":
    main()