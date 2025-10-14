from fastapi import FastAPI

app = FastAPI()

@app.post("/data")
async def receive_data(data: dict):
    return {"received_data": data, "message": "Data received successfully!"}
