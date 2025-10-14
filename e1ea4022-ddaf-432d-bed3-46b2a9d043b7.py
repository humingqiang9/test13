from fastapi import FastAPI
from pydantic import BaseModel
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None

@app.post("/items/")
async def create_item(item: Item):
    item_id = str(uuid.uuid4())
    # Here you would typically save the item to a database
    # For this example, we'll just return the generated ID
    return {"id": item_id, "name": item.name, "description": item.description}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)