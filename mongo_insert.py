import random
import string
from pymongo import MongoClient

# Generate a random string for the filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Define the document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_filename": random_filename
}

# Attempt to connect to MongoDB and insert the document
try:
    # Connect to MongoDB (assumes a local instance or standard connection string)
    client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000) # 5 second timeout

    # Access a database (creates it if it doesn't exist)
    db = client['my_test_database']

    # Access a collection (creates it if it doesn't exist)
    collection = db['my_test_collection']

    # Insert the document into the collection
    result = collection.insert_one(document)

    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Document content: {document}")
    
    # Confirm connection worked before proceeding
    client.admin.command('ping') # This will raise an exception if not connected
    mongo_success = True
    print("Successfully connected to MongoDB!")
    
except Exception as e:
    print(f"Could not connect to MongoDB or insert document: {e}")
    print("Generating the random Python file anyway...")
    mongo_success = False

# Save this script with the random filename
with open(random_filename, 'w') as f:
    f.write('# Generated Python script\n')
    f.write('# This script inserts a document into MongoDB\n')
    f.write(f'document = {document}\n')
    f.write('print(f"Generated document: {document}")\n')

print(f"Script saved as: {random_filename}")
