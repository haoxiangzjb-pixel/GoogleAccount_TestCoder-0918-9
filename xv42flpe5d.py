#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
try:
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access a database
    db = client['sample_database']
    
    # Create/access a collection
    collection = db['sample_collection']
    
    # Create a random document to insert
    random_document = {
        'name': 'Sample Document',
        'value': random.randint(1, 100),
        'description': 'This is a randomly generated document',
        'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
        'timestamp': '2023-10-19'
    }
    
    # Insert the document
    result = collection.insert_one(random_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Inserted document: {random_document}")
    
    # Verify the document was inserted by finding it
    inserted_doc = collection.find_one({'_id': result.inserted_id})
    print(f"Verified document from database: {inserted_doc}")
    
except Exception as e:
    print(f"An error occurred: {e}")
    print("Make sure MongoDB is running on your system")

finally:
    # Close the connection
    if 'client' in locals():
        client.close()
    print("Connection closed.")