from http.server import HTTPServer, BaseHTTPRequestHandler
import json
import threading
import time

class SimpleHTTPRequestHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-type', 'application/json')
        self.end_headers()
        
        response_data = {
            "message": "Hello from local server!",
            "timestamp": time.time(),
            "data": "This is a sample response for Kotlin coroutine network request"
        }
        
        self.wfile.write(json.dumps(response_data).encode())

def start_server():
    server = HTTPServer(('localhost', 8000), SimpleHTTPRequestHandler)
    server.serve_forever()

if __name__ == "__main__":
    print("Starting server on port 8000...")
    start_server()