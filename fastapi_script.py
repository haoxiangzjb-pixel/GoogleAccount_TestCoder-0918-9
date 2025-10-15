from fastapi import FastAPI
import uvicorn
import random
import string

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
    # Generate a random filename for the script
    random_filename = "fastapi_endpoint_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
    print(f"Saving endpoint definition to {random_filename}")

    # Save the current script content to the random filename
    # Note: This is a simulation. In practice, you'd define the endpoint in the target file directly.
    with open(random_filename, 'w') as f:
        f.write('''from fastapi import FastAPI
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
''')
    print(f"FastAPI endpoint saved to {random_filename}")

    # Run the newly created file to start the server
    uvicorn.run(app, host="127.0.0.1", port=8000)
