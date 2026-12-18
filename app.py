import os

import mysql.connector
from flask import Flask, jsonify, render_template, request

app = Flask(__name__)

# Read database statistics
def get_database_stats():
    with mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
        connection_timeout=5,
    ) as connection:
        with connection.cursor(dictionary=True) as cursor:
            cursor.execute("""
                SELECT
                    (SELECT COUNT(*) FROM hospitals) AS hospitals,
                    (SELECT COUNT(*) FROM species) AS species,
                    (SELECT COUNT(*) FROM antibiotics) AS antibiotics,
                    (SELECT COUNT(*) FROM isolates) AS isolates,
                    (SELECT COUNT(*) FROM resistance_test) AS tests
            """)
            return cursor.fetchone()

# Read resistant tests for one species from the database
def get_resistant_tests(species, hospital_id):
    connection = mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
        connection_timeout=5,
    )
    cursor = connection.cursor(dictionary=True)

    # Without a hospital_id the query returns all hospitals
    query = """
        SELECT i.isolate_id, sp.species_name, h.name AS hospital_name, h.city, a.antibiotic_name,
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
    cursor.close()
    connection.close()

    return rows

# Show the home page with the search form
@app.route("/")
def home():
    stats = get_database_stats()
    return render_template("index.html", stats=stats)

@app.route("/stats")
def stats():
    stats = get_database_stats()
    return f"Total tests: {stats['tests']}"

# Show the Help, About and Contact pages
@app.route("/help")
def help_page():
    return render_template("help.html")

@app.route("/about")
def about():
    return render_template("about.html")

@app.route("/contact")
def contact():
    return render_template("contact.html")

# Show the results page with table, chart and map
@app.route("/results")
def results():
    # Read the search values from the URL
    species = request.args.get("species", "").strip()
    hospital_id = request.args.get("hospital_id", type=int)
    if "hospital_id" in request.args and hospital_id is None:
        return "Invalid hospital ID", 400

    rows = get_resistant_tests(species, hospital_id)

    connection = mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
    )
    cursor = connection.cursor(dictionary=True)

    # Count resistant tests per antibiotic for the chart
    tests_by_antibiotics = {}

    for row in rows:
        if not isinstance(row, dict):
            raise ValueError("Expected a database row with column names.")

        antibiotic = row["antibiotic_name"]

        if antibiotic not in tests_by_antibiotics:
            tests_by_antibiotics[antibiotic] = 0
        tests_by_antibiotics[antibiotic] += 1

    # Count resistant isolates per hospital for the map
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

    # Split the counts into two lists for the chart
    labels = list(tests_by_antibiotics.keys())
    values = list(tests_by_antibiotics.values())

    return render_template(
        "results.html",
        species=species,
        rows=rows,
        labels=labels,
        values=values,
        map_rows=map_rows,
        hospital_id=hospital_id,
    )

# Return the same results as JSON
@app.route("/api/results")
def api_results():
    species = request.args.get("species", "").strip()
    hospital_id = request.args.get("hospital_id", type=int)

    if "hospital_id" in request.args and hospital_id is None:
        return jsonify({"error": "Invalid hospital ID"}), 400

    rows = get_resistant_tests(species, hospital_id)
    return jsonify(rows)

# Show one isolate with all its tests
@app.route("/isolates/<int:isolate_id>")
def isolate_detail(isolate_id):
    hospital_id = request.args.get("hospital_id", type=int)
    connection = mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="antibiotic_resistance",
    )
    cursor = connection.cursor(dictionary=True)

    # Read the isolate with its species and hospital
    isolate_query = """
        SELECT i.isolate_id, sp.species_name, h.name AS hospital_name, h.city
        FROM isolates AS i
        JOIN species AS sp ON sp.species_id = i.species_id
        JOIN samples AS s ON s.sample_id = i.sample_id
        JOIN hospitals AS h ON h.hospital_id = s.hospital_id
        WHERE i.isolate_id = %s
    """
    cursor.execute(isolate_query, (isolate_id,))
    isolate = cursor.fetchone()

    # Read all tests for this isolate
    tests_query = """
        SELECT a.antibiotic_name, rt.test_date, rt.result
        FROM resistance_test AS rt
        JOIN antibiotics AS a ON a.antibiotic_id = rt.antibiotic_id
        WHERE rt.isolate_id = %s
        ORDER BY a.antibiotic_name
    """
    cursor.execute(tests_query, (isolate_id,))
    tests = cursor.fetchall()

    cursor.close()
    connection.close()

    if isolate is None:
        return "Isolate not found", 404

    return render_template("isolate.html", isolate=isolate, tests=tests, hospital_id=hospital_id,)

