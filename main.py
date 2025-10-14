from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/")
async def root():
    # Generate a random filename
    random_filename = f"endpoint_{uuid.uuid4().hex}.py"
    
    # Example endpoint code to save
    endpoint_code = '''from fastapi import FastAPI

app = FastAPI()

@app.post("/data")
async def receive_data(data: dict):
    return {"received_data": data, "message": "Data received successfully!"}
'''
    
    # Write the endpoint code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(endpoint_code)
    
    return {"message": f"FastAPI endpoint saved to {random_filename}", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)