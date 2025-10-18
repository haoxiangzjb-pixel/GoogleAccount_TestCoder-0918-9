import mysql.connector
import random
import string

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - update these with your database details
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        cursor = connection.cursor()
        
        # Example SELECT query - modify this as needed
        select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your table name
        cursor.execute(select_query)
        
        # Fetch all records
        records = cursor.fetchall()
        
        print(f"Total number of records: {cursor.rowcount}")
        print("Records:")
        for row in records:
            print(row)
            
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Closing database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()
    
    # Generate a random filename for this script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    print(f"This script could be saved with a random name like: {random_name}.py")