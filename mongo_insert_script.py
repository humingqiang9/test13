import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your actual MongoDB connection details
MONGO_URI = "mongodb://localhost:27017/"  # Default local URI
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# --- Main Script ---
def main():
    # Connect to MongoDB
    client = MongoClient(MONGO_URI)
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # Generate a random string for the filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

    # Define the document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_filename_associated": random_filename
    }

    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")

    # Close the connection
    client.close()

    print(f"Script associated with filename: {random_filename}")

if __name__ == "__main__":
    main()
