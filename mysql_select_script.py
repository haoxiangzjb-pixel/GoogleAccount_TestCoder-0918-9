import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    Note: You'll need to install mysql-connector-python package first.
    """
    try:
        # Establish connection to MySQL
        # Note: Replace these with your actual MySQL credentials
        connection = mysql.connector.connect(
            host='localhost',  # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',  # Replace with your MySQL username
            password='your_password'  # Replace with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (replace with your actual query)
            query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table
            cursor.execute(query)
            
            # Fetch all results
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Execute the MySQL query function (commented out to avoid connection errors if MySQL is not available)
    # execute_mysql_select()
    
    # Generate a random filename and save this script with that name
    import os
    random_filename = generate_random_filename()
    
    # Read the current script
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write to a new file with random name
    with open(random_filename, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    
    # Show the content of the newly created file
    print(f"\nContent of {random_filename}:")
    print(script_content)