from flask import Flask

app = Flask(__name__)

@app.route('/data')
def get_data():
    return {
        "message": "Hello from the Flask app!",
        "status": "success",
        "data": {
            "item1": "value1",
            "item2": 42,
            "item3": True
        }
    }

if __name__ == '__main__':
    app.run(debug=True)