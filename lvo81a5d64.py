import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f'Successfully connected to SQLite database: {db_file}')
    except sqlite3.Error as e:
        print(f'Error connecting to database: {e}')
    return conn

def create_table(conn):
    """Create a sample table in the database"""
    try:
        sql_create_sample_table = """
        CREATE TABLE IF NOT EXISTS sample_data (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            value REAL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );"""
        
        cursor = conn.cursor()
        cursor.execute(sql_create_sample_table)
        conn.commit()
        print('Table "sample_data" created successfully or already exists.')
    except sqlite3.Error as e:
        print(f'Error creating table: {e}')

def main():
    # Generate a random database name for demonstration
    random_db_name = 'sample_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Create a database connection
    conn = create_connection(random_db_name)
    
    # Create table if connection is successful
    if conn is not None:
        create_table(conn)
        conn.close()
        print(f'Database connection closed. Database saved as: {random_db_name}')
    else:
        print('Error: Cannot create database connection.')

if __name__ == '__main__':
    main()
