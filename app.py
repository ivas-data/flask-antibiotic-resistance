# Import os for reading environment variables and MySQL connector for database access
import os
import mysql.connector

from flask import Flask

# Create the Flask application
app = Flask(__name__)

# Flask calls home() when someone opens the home page at "/".
@app.route("/")
def home():
    return "Flask works!"


# Adding a new route /stats that connects to the data base and returns number of tests
@app.route("/stats")
def stats():
    with mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
        connection_timeout=5,
    ) as connection:
        with connection.cursor() as cours:
            cours.execute("SELECT COUNT(*) FROM resistance_test")
            total_results = cours.fetchone()[0]

    return f"Total tests: {total_results}"







