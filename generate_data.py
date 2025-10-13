import json
import random
import string
from datetime import datetime

def generate_mock_data():
    """Generates a mock JSON object simulating an API response."""
    data = {
        "status": "success",
        "timestamp": datetime.now().isoformat(),
        "data": {
            "user_id": random.randint(1000, 9999),
            "username": "".join(random.choices(string.ascii_lowercase + string.digits, k=8)),
            "email": f"{''.join(random.choices(string.ascii_lowercase, k=5))}@example.com",
            "is_active": random.choice([True, False]),
            "profile": {
                "first_name": "".join(random.choices(string.ascii_letters, k=6)),
                "last_name": "".join(random.choices(string.ascii_letters, k=6)),
                "age": random.randint(18, 65)
            }
        }
    }
    return data

def save_to_random_file(data, directory="/workspace/data"):
    """Saves the data to a randomly named JSON file in the specified directory."""
    random_filename = "".join(random.choices(string.ascii_lowercase + string.digits, k=12)) + ".json"
    filepath = f"{directory}/{random_filename}"
    with open(filepath, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2)
    print(f"Data saved to {filepath}")
    return filepath

if __name__ == "__main__":
    mock_data = generate_mock_data()
    save_to_random_file(mock_data)