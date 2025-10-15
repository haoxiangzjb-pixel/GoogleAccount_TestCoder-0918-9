from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.post("/data")
async def receive_post(request_data: dict):
    """
    Accepts a POST request with JSON data.
    """
    # Process the received data (for now, just print it)
    print(f"Received POST data: {request_data}")
    return {"message": "Data received successfully", "received_data": request_data}

if __name__ == "__main__":
    uvicorn.run(app, host="127.0.0.1", port=8000)
