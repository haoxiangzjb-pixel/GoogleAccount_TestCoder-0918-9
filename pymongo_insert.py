import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.utcnow()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
    except Exception as e:
        print(f"An error occurred during MongoDB operations: {e}")
        print("Continuing to create random file...")
    
    try:
        # Generate random filename
        random_filename = generate_random_filename()
        
        # Save this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write('''import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.utcnow()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
    except Exception as e:
        print(f"An error occurred during MongoDB operations: {e}")
        print("Continuing to create random file...")
    
    try:
        # Generate random filename
        random_filename = generate_random_filename()
        
        # Save this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write("This script inserts a document to MongoDB and saves itself with a random name")
        print(f"Script saved to: {random_filename}")
        
    except Exception as e:
        print(f"An error occurred while saving the file: {e}")
    finally:
        # Close the connection if client was created successfully
        try:
            client.close()
        except:
            pass

if __name__ == "__main__":
    insert_document()
''')
        
        print(f"Script saved to: {random_filename}")
        
    except Exception as e:
        print(f"An error occurred while saving the file: {e}")
    finally:
        # Close the connection if client was created successfully
        try:
            client.close()
        except:
            pass

if __name__ == "__main__":
    insert_document()