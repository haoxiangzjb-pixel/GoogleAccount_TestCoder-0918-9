import redis
import random
import string

# Connect to Redis (adjust host and port as needed)
r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

def generate_random_key():
    """Generate a random key name."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def set_key_value(key, value):
    """Set a key-value pair in Redis."""
    try:
        result = r.set(key, value)
        if result:
            print(f"Successfully set key '{key}' with value '{value}'")
            return True
        else:
            print(f"Failed to set key '{key}'")
            return False
    except redis.RedisError as e:
        print(f"Redis error occurred: {e}")
        return False

if __name__ == "__main__":
    # Generate a random key
    random_key = generate_random_key()
    value = "Hello, Redis!"
    
    # Set the key-value pair
    set_key_value(random_key, value)