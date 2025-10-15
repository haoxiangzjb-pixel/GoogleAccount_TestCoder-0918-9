from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: dict):
    """
    Accepts a POST request with JSON data and saves it to a randomly named .py file
    """
    # Generate a random filename
    random_filename = f"received_data_{uuid.uuid4().hex[:8]}.py"
    
    # Prepare the content to save
    content = f"# Received POST data\nreceived_data = {repr(item)}\n"
    
    # Write the content to the randomly named file
    with open(random_filename, "w") as f:
        f.write(content)
    
    return {
        "message": f"Data received and saved to {random_filename}",
        "filename": random_filename,
        "received_data": item
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)