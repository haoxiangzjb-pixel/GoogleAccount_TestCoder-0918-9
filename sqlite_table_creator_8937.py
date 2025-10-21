import sqlite3
import random
import string

def create_sqlite_table():
    """Creates a SQLite database and table with sample data."""
    
    # Generate a random database name
    db_name = 'sample_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = 'users'
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('Alice Johnson', 'alice@example.com', 28),
        ('Bob Smith', 'bob@example.com', 35),
        ('Charlie Brown', 'charlie@example.com', 22),
        ('Diana Prince', 'diana@example.com', 30),
        ('Eve Adams', 'eve@example.com', 26)
    ]
    
    cursor.executemany(f'INSERT OR IGNORE INTO {table_name} (name, email, age) VALUES (?, ?, ?)', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    
    # Display the created table info
    print(f"Database '{db_name}' created successfully!")
    print(f"Table '{table_name}' created with {len(sample_data)} sample records.")
    
    # Show table contents
    cursor.execute(f'SELECT * FROM {table_name}')
    rows = cursor.fetchall()
    print("\nTable contents:")
    for row in rows:
        print(row)
    
    conn.close()

if __name__ == "__main__":
    create_sqlite_table()