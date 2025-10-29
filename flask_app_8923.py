from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    # Generate some random data to return
    random_data = {
        'id': random.randint(1, 1000),
        'name': ''.join(random.choices(string.ascii_letters, k=10)),
        'value': random.random(),
        'status': 'active' if random.choice([True, False]) else 'inactive',
        'items': [random.randint(1, 100) for _ in range(5)]
    }
    
    return jsonify(random_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask JSON API!'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)