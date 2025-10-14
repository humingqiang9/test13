import requests
import json
import os
import uuid

def call_api_and_save_response(url, output_directory="."):
    """
    Calls a REST API endpoint and saves the response to a JSON file with a random name.

    Args:
        url (str): The URL of the REST API endpoint to call.
        output_directory (str): The directory to save the output file. Defaults to the current directory.

    Returns:
        str: The path of the file where the response was saved, or None on failure.
    """
    try:
        print(f"Making GET request to: {url}")
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses (4xx or 5xx)

        # Generate a random filename using UUID
        random_filename = f"api_response_{uuid.uuid4().hex}.json"
        output_path = os.path.join(output_directory, random_filename)

        # Write the JSON response to the file
        with open(output_path, 'w', encoding='utf-8') as f:
            json.dump(response.json(), f, indent=4)

        print(f"API response successfully saved to: {output_path}")
        return output_path

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"An error occurred while decoding the JSON response: {e}")
        return None
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return None

if __name__ == "__main__":
    # Example API endpoint that returns JSON data
    API_URL = "https://jsonplaceholder.typicode.com/posts/1"
    OUTPUT_DIR = "/workspace"

    saved_file_path = call_api_and_save_response(API_URL, OUTPUT_DIR)
    if saved_file_path:
        print(f"Script completed. Data saved to {saved_file_path}.")
    else:
        print("Script failed to retrieve or save data.")