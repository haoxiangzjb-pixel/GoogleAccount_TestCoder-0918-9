from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    # Generate some sample JSON data
    data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'success',
        'items': [
            {'item_id': 1, 'name': 'Item 1'},
            {'item_id': 2, 'name': 'Item 2'},
            {'item_id': 3, 'name': 'Item 3'}
        ]
    }
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True)