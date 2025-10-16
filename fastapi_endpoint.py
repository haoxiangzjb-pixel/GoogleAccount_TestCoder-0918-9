from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Example request body model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float

@app.post("/items/")
async def create_item(item: Item):
    """
    A sample POST endpoint that accepts item data and returns it with a generated ID
    """
    # Generate a random ID for the item
    item_id = str(uuid.uuid4())
    
    # Return the created item with its ID
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "price": item.price,
        "message": "Item created successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)