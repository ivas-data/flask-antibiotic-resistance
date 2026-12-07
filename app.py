# Import os for reading environment variables and MySQL connector for database access
import os
import mysql.connector

from flask import Flask, render_template, request

# Create the Flask application
app = Flask(__name__)

# Flask calls home() when someone opens the home page at "/".
@app.route("/")
def home():
    return render_template("index.html")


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


@app.route("/results")
def results():
    species = request.args.get("species", "")

    connection = mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
    )
    cursor = connection.cursor(dictionary=True)

    query = """
        SELECT sp.species_name, h.name AS hospital_name, h.city,
        a.antibiotic_name, rt.result
        FROM resistance_test AS rt
        JOIN isolates AS i ON i.isolate_id = rt.isolate_id
        JOIN species AS sp ON sp.species_id = i.species_id
        JOIN samples AS s ON s.sample_id = i.sample_id
        JOIN hospitals AS h ON h.hospital_id = s.hospital_id
        JOIN antibiotics AS a ON a.antibiotic_id = rt.antibiotic_id
        WHERE sp.species_name = %s AND rt.result = 'Resistant'
    """
    cursor.execute(query, (species,))
    rows = cursor.fetchall()

    cursor.close()
    connection.close()

    return render_template("results.html", species=species, rows=rows)


