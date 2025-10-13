import requests
import json
import os
import uuid

def call_api_and_save():
  """
  Calls a REST API and saves the response to a randomly named .py file.
  """
  # Example API: JSONPlaceholder
  api_url = "https://jsonplaceholder.typicode.com/posts/1"

  try:
    response = requests.get(api_url)
    response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

    data = response.json()

    # Generate a random filename using uuid
    random_filename = f"{str(uuid.uuid4())}.py"

    with open(random_filename, 'w', encoding='utf-8') as f:
      # Save the API response as a Python dictionary in the file
      f.write(f"# Data fetched from {api_url}\n")
      f.write("api_response = ")
      # Use json.dumps for clean formatting
      f.write(json.dumps(data, indent=2))

    print(f"API data successfully fetched and saved to {random_filename}")

  except requests.exceptions.RequestException as e:
    print(f"An error occurred while fetching the API: {e}")
  except IOError as e:
    print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
  call_api_and_save()