import random
import string
import os

# The PyMongo script content
pymongo_script = '''import pymongo
import random
import string

# Connect to MongoDB (assuming local installation with default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["test_database"]

# Create/access a collection
collection = db["test_collection"]

# Generate a random document to insert
random_document = {
    "name": "John Doe",
    "age": random.randint(18, 65),
    "email": f"user{random.randint(100, 999)}@example.com",
    "timestamp": "2023-01-01",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document
result = collection.insert_one(random_document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted by finding it
found_document = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_document}")

# Close the connection
client.close()
'''

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"PyMongo script saved to: {random_filename}")