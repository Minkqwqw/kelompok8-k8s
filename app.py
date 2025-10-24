from flask import Flask
import os

app = Flask(__name__)

@app.route('/')
def hello():
    # Ambil nama host (nama Pod) dari environment variable
    pod_name = os.environ.get('HOSTNAME', 'localhost')
    return f"<h3>Hello, Ming!</h3><p>Aplikasi ini berjalan di Pod: {pod_name}</p>"

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5000)