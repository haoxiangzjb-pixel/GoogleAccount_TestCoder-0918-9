import pymongo
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def simulate_document_insertion():
    """Simulate inserting a document to MongoDB and create a randomly named Python file with PyMongo code"""
    try:
        # Simulated document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        print("Simulating document insertion...")
        print(f"Document to insert: {sample_document}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # PyMongo script content that would insert a document
        script_content = '''import pymongo
import random
import string

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access database
        db = client["sample_db"]
        
        # Create or access collection
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {
            "name": "Sample User",
            "age": 25,
            "email": "sample@example.com",
            "city": "San Francisco",
            "created_at": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        # Close the connection
        if 'client' in locals():
            client.close()

if __name__ == "__main__":
    insert_document()
'''
        
        # Write the script content to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(script_content)
        
        print(f"PyMongo script saved to randomly named file: {random_filename}")
        print("File contents:")
        print("-" * 50)
        print(script_content)
        print("-" * 50)
        
        # List the created file in the workspace
        print("\\nFiles in workspace:")
        for file in os.listdir('.'):
            if file.endswith('.py'):
                print(f"  - {file}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    simulate_document_insertion()