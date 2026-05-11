import redis

# Connect to Redis (default localhost:6379)
r = redis.Redis(host='localhost', port=6379, db=0)

# Set a key-value pair
r.set('my_key', 'my_value')

# Verify the value was set
value = r.get('my_key')
print(f"Value for 'my_key': {value.decode()}")
