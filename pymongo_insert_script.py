import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)
        
        # Create or access database
        db = client["sample_db"]
        
        # Create or access collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
    except Exception as e:
        print(f"MongoDB connection error (this is expected if MongoDB is not running): {e}")
        print("Creating the random Python file anyway...")
    
    # Create the PyMongo script content regardless of MongoDB connection
    script_content = '''import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access database and collection
db = client["sample_db"]
collection = db["sample_collection"]

# Sample document to insert
document = {
    "name": "Jane Smith",
    "age": 25,
    "email": "jane.smith@example.com",
    "city": "San Francisco",
    "timestamp": "2023-01-01T00:00:00Z"
}

# Insert document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Close connection
client.close()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")
    
    # Close the MongoDB connection if it was established
    try:
        client.close()
    except:
        pass

if __name__ == "__main__":
    insert_document()