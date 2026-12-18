# Antibiotic-Resistant Bacteria Explorer

A Flask web app for exploring simulated antibiotic resistance test results stored in MySQL. I created this app as a university project at FHNW.

## Features

- Search for resistant test results by bacterial species.
- View a results table with ChEBI links where available.
- See a bar chart of resistant tests per antibiotic.
- Explore eight demo hospitals on a map and filter results by hospital.
- Open an isolate from the results table to see all of its tests.
- Retrieve the search results as JSON through the API.
- Find project information on the Help, About, and Contact pages.

## Database

The MySQL database `antibiotic_resistance` contains eight tables. The main path through the data is hospital → sample → isolate → resistance test. Each test is linked to an antibiotic, which can have zero or one ChEBI record.

![Entity–relationship diagram](docs/EER_Diagram.png)

The editable MySQL Workbench model is in `docs/EER.mwb`. The hospital data is also available in `data/hospitals.csv`.

## Requirements

- Python 3.12
- MySQL Server 8.0
- Conda for the setup below

## Local setup

### 1. Clone the repository and install dependencies

```bash
git clone https://github.com/ivas-data/flask-antibiotic-resistance.git
cd flask-antibiotic-resistance
conda create -n flask-db python=3.12
conda activate flask-db
python -m pip install -r requirements.txt
```

### 2. Import the database

Only the final dump is required for installation.
The SQL scripts 01–05 document earlier development steps
and should not be executed during setup.

Create an empty MySQL database named `antibiotic_resistance` and import the final dump:

```bash
mysql -u root -p -e "CREATE DATABASE antibiotic_resistance"
mysql -u root -p antibiotic_resistance < sql/06_antibiotic_resistance_dump.sql
```

In MySQL Workbench, use **Server → Data Import → Import from Self-Contained File** and select `antibiotic_resistance` as the **Default Target Schema**. The final dump contains the schema and demo data. It restores **8 hospitals, 22 isolates, and 32 test records**. 

### 3. Configure the connection and start Flask

Run these commands in Bash or WSL. Replace `root` with your MySQL username if needed.

```bash
export DB_HOST=127.0.0.1
export DB_PORT=3306
export DB_USER=root
IFS= read -rs -p "MySQL password: " DB_PASSWORD
printf '\n'
export DB_PASSWORD
python -m flask --app app run
```

Open <http://127.0.0.1:5000/> in your browser. Set the connection values again when you open a new terminal. The chart, map tiles, and external ChEBI pages need an internet connection.

## Example URLs

Open these paths at `http://127.0.0.1:5000` after starting Flask.

| Path | What it shows |
| --- | --- |
| `/` | Home page with the search form |
| `/results?species=Escherichia+coli` | Results table, chart, and map |
| `/results?species=Escherichia+coli&hospital_id=5` | Results filtered to St. Gallen |
| `/isolates/18` | All tests for isolate 18 |
| `/api/results?species=Escherichia+coli` | The same search results as JSON |
| `/stats` | Total number of tests as plain text |
| `/help`, `/about`, `/contact` | Information pages |

## Demo data and sources

The patient records, hospitals, samples, isolates, and test results are simulated for this university project.

- Background on priority resistance patterns: [WHO Bacterial Priority Pathogens List 2024](https://www.who.int/publications/i/item/9789240093461/).
- Antibiotic information: [ChEBI](https://www.ebi.ac.uk/chebi/).
- Maps and charts: [Leaflet](https://leafletjs.com/), [OpenStreetMap contributors](https://www.openstreetmap.org/copyright), and [Chart.js](https://www.chartjs.org/).
- Side image: Human neutrophil ingesting MRSA, NIAID / NIH,
  [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Human_neutrophil_ingesting_MRSA.jpg).

## AI assistance

I used AI for guidance on Flask, troubleshooting, and selected parts of the code, including the map.

## Author

Ivana Stankovic, FHNW