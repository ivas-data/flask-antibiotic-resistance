import os

import mysql.connector
from flask import Flask, render_template, request

app = Flask(__name__)


# Read the number of tests from the database.
def get_total_tests():
    with mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
        connection_timeout=5,
    ) as connection:
        with connection.cursor() as cursor:
            cursor.execute("SELECT COUNT(*) FROM resistance_test")
            row = cursor.fetchone()
            if not isinstance(row, tuple):
                raise ValueError("Expected one row with the test count.")
            total_tests = row[0]

    return total_tests


@app.route("/")
def home():
    total_tests = get_total_tests()
    return render_template("index.html", total_tests=total_tests)


@app.route("/stats")
def stats():
    return f"Total tests: {get_total_tests()}"

@app.route("/help")
def help_page():
    return render_template("help.html")


@app.route("/about")
def about():
    return render_template("about.html")


@app.route("/contact")
def contact():
    return render_template("contact.html")

@app.route("/results")
def results():
    species = request.args.get("species", "")
    hospital_id = request.args.get("hospital_id", type=int)

    connection = mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
    )
    cursor = connection.cursor(dictionary=True)

    query = """
        SELECT sp.species_name, h.name AS hospital_name, h.city, a.antibiotic_name,
               rt.result, c.chebi_id, c.source_url
        FROM resistance_test AS rt
        JOIN isolates AS i ON i.isolate_id = rt.isolate_id
        JOIN species AS sp ON sp.species_id = i.species_id
        JOIN samples AS s ON s.sample_id = i.sample_id
        JOIN hospitals AS h ON h.hospital_id = s.hospital_id
        JOIN antibiotics AS a ON a.antibiotic_id = rt.antibiotic_id
        LEFT JOIN antibiotic_chebi AS c ON c.antibiotic_id = a.antibiotic_id
        WHERE sp.species_name = %s AND rt.result = 'Resistant'
            AND (%s IS NULL OR h.hospital_id = %s)
    """

    cursor.execute(query, (species, hospital_id, hospital_id))
    rows = cursor.fetchall()

    tests_by_antibiotics = {}

    for row in rows:
        if not isinstance(row, dict):
            raise ValueError("Expected a database row with column names.")

        antibiotic = row["antibiotic_name"]

        if antibiotic not in tests_by_antibiotics:
            tests_by_antibiotics[antibiotic] = 0
        tests_by_antibiotics[antibiotic] += 1

    map_query = """
        SELECT h.hospital_id, h.name AS hospital_name, h.city,
               h.latitude, h.longitude,
               COUNT(DISTINCT rt.isolate_id) AS total
        FROM hospitals AS h
        JOIN species AS sp ON sp.species_name = %s
        LEFT JOIN samples AS s ON s.hospital_id = h.hospital_id
        LEFT JOIN isolates AS i ON i.sample_id = s.sample_id
            AND i.species_id = sp.species_id
        LEFT JOIN resistance_test AS rt ON rt.isolate_id = i.isolate_id
            AND rt.result = 'Resistant'
        GROUP BY h.hospital_id, h.name, h.city, h.latitude, h.longitude
        ORDER BY h.city
    """

    cursor.execute(map_query, (species,))
    map_rows = cursor.fetchall()
    cursor.close()
    connection.close()

    labels = list(tests_by_antibiotics.keys())
    values = list(tests_by_antibiotics.values())

    return render_template(
        "results.html",
        species=species,
        rows=rows,
        labels=labels,
        values=values,
        map_rows=map_rows,
    )





