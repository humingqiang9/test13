import random
import string
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Replace with your MongoDB URI
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    """Generates a random filename consisting of letters and digits."""
    letters_and_digits = string.ascii_letters + string.digits
    return ''.join(random.choice(letters_and_digits) for _ in range(length)) + ".py"

def main():
    # Connect to MongoDB
    client = MongoClient(MONGO_URI)
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York"
    }

    try:
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")

        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to: {random_filename}")

        # Save this script (or any content) to the randomly named file
        # For this example, we'll save just the core insertion logic.
        script_content = '''# Auto-generated script
from pymongo import MongoClient

client = MongoClient("mongodb://localhost:27017/")
db = client["test_db"]
collection = db["test_collection"]

document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York"
}

result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")
'''

        with open(random_filename, 'w') as f:
            f.write(script_content)

        print(f"Script successfully saved to {random_filename}")

    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        # Close the connection
        client.close()

if __name__ == "__main__":
    main()
