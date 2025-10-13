import random
import string
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance or standard connection string)
client = MongoClient('mongodb://localhost:27017/')
db = client['test_database']
collection = db['test_collection']

# Create a random document
random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
document = {
    "random_id": random_id,
    "data": "This is a test document inserted by PyMongo.",
    "value": random.randint(1, 100)
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")
