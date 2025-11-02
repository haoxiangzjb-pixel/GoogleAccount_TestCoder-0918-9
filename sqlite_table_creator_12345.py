#!/usr/bin/env python3
"""
This script creates a SQLite table in a database file.
"""

import sqlite3
import os
import random
import string


def create_random_db_filename():
    """Create a random database filename."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"database_{random_string}.db"


def create_table():
    """Create a sample table in SQLite database."""
    # Create a random database filename
    db_filename = create_random_db_filename()
    
    # Connect to SQLite database (it will be created if it doesn't exist)
    conn = sqlite3.connect(db_filename)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = "users"
    cursor.execute(f"""
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    """)
    
    # Insert some sample data
    sample_data = [
        ("John Doe", "john@example.com", 30),
        ("Jane Smith", "jane@example.com", 25),
        ("Bob Johnson", "bob@example.com", 35)
    ]
    
    cursor.executemany(
        "INSERT INTO users (name, email, age) VALUES (?, ?, ?)",
        sample_data
    )
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Table 'users' created successfully in {db_filename}")
    print(f"Sample data inserted into the table.")
    
    # Verify the data
    conn = sqlite3.connect(db_filename)
    cursor = conn.cursor()
    
    cursor.execute("SELECT * FROM users")
    rows = cursor.fetchall()
    
    print("\nData in the table:")
    for row in rows:
        print(row)
    
    conn.close()


if __name__ == "__main__":
    create_table()