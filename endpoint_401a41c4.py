from fastapi import FastAPI

app = FastAPI()


@app.post("/endpoint")
async def post_endpoint():
    """
    A simple POST endpoint that accepts requests.
    """
    return {"message": "POST request received successfully"}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
