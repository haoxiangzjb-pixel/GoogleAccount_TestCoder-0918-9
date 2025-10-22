import redis

def set_redis_key_value():
    # Connect to Redis (assuming default localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = 'my_key'
        value = 'my_value'
        r.set(key, value)
        
        print(f'Successfully set {key} = {value}')
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f'Retrieved value: {retrieved_value}')
        
        return True
    except Exception as e:
        print(f'Error connecting to Redis: {e}')
        return False

if __name__ == '__main__':
    set_redis_key_value()
