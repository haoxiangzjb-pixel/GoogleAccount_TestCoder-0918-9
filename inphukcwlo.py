import pymongo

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
