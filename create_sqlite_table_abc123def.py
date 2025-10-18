#!/usr/bin/env python3
"""
Python script that creates a SQLite table.
This script demonstrates how to create a SQLite database and table using Python.
"""

import sqlite3
import os
import random
import string


def create_random_table():
    """Create a SQLite database with a randomly named table."""
    # Generate a random database filename
    db_filename = 'random_db_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_filename)
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    
    # Create a sample table with id, name, and email columns
    create_table_sql = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
    """
    
    cursor.execute(create_table_sql)
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com'),
        ('Jane Smith', 'jane@example.com'),
        ('Bob Johnson', 'bob@example.com')
    ]
    
    insert_sql = f"INSERT INTO {table_name} (name, email) VALUES (?, ?);"
    cursor.executemany(insert_sql, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_filename}' created successfully!")
    print(f"Table '{table_name}' created with sample data.")
    print(f"Table contains {len(sample_data)} sample records.")
    
    return db_filename, table_name


def view_table_contents(db_filename, table_name):
    """View the contents of the created table."""
    conn = sqlite3.connect(db_filename)
    cursor = conn.cursor()
    
    select_sql = f"SELECT * FROM {table_name};"
    cursor.execute(select_sql)
    
    rows = cursor.fetchall()
    print(f"\nContents of table '{table_name}':")
    for row in rows:
        print(row)
    
    conn.close()


if __name__ == "__main__":
    print("Creating SQLite table...")
    db_file, table = create_random_table()
    
    # View the contents
    view_table_contents(db_file, table)
    
    # Clean up - remove the database file after demonstration
    print(f"\nCleaning up: removing {db_file}")
    os.remove(db_file)