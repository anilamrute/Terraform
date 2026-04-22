from flask import Flask, jsonify
import socket

app = Flask(__name__)

@app.route('/')
def home():
    # This helps you identify which EC2 instance is responding
    hostname = socket.gethostname()
    return f"<h1>Hello from DevOps!</h1><p>Responding from Hostname: {hostname}</p>"

@app.route('/health')
def health():
    return jsonify(status="UP"), 200

if __name__ == "__main__":
    # 0.0.0.0 makes it accessible outside the local machine
    app.run(host='0.0.0.0', port=80)