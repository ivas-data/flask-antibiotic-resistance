from flask import Flask

# Create the Flask application
app = Flask(__name__)

# Flask calls home() when someone opens the home page at "/".
@app.route("/")
def home():
    return "Flask works!"




