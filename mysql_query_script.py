import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    Note: You'll need to install mysql-connector-python package first.
    """
    
    # Database connection parameters - these would need to be configured for your specific database
    config = {
        'user': 'your_username',
        'password': 'your_password',
        'host': 'localhost',  # or your MySQL server address
        'database': 'your_database',
        'raise_on_warnings': True
    }
    
    try:
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute a SELECT query (example - replace with your actual query)
            query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
            cursor.execute(query)
            
            # Fetch all results
            records = cursor.fetchall()
            
            # Print the results
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error connecting to MySQL: {error}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """Generate a random Python filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"mysql_query_{random_string}.py"

if __name__ == "__main__":
    # Execute the query
    execute_mysql_select()
    
    # Generate a random filename and print it
    random_filename = generate_random_filename()
    print(f"This script would be saved with a name like: {random_filename}")