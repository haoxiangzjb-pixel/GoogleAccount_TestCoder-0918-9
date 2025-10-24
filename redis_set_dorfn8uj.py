import redis
import sys

# Connect to Redis server (assumes Redis is running on localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    print("Connected to Redis server")
except Exception as e:
    print(f"Failed to connect to Redis: {e}")
    sys.exit(1)

# Set a key-value pair
key = "example_key"
value = "example_value"
try:
    r.set(key, value)
    print(f"Set key '{key}' with value '{value}'")
    
    # Verify the value was set
    retrieved_value = r.get(key)
    print(f"Retrieved value for '{key}': {retrieved_value}")
except Exception as e:
    print(f"Error setting or getting key-value: {e}")

print("Script completed")