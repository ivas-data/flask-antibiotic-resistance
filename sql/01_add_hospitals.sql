USE antibiotic_resistance;

CREATE TABLE hospitals (
    hospital_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    latitude DECIMAL(8, 5) NOT NULL,
    longitude DECIMAL(8, 5) NOT NULL
);

INSERT INTO hospitals (name, city, latitude, longitude)
VALUES
    ('Demo Hospital Basel', 'Basel', 47.56, 7.59),
    ('Demo Hospital Zürich', 'Zürich', 47.38, 8.54);

ALTER TABLE samples
    ADD COLUMN hospital_id INT NULL,
    ADD CONSTRAINT fk_samples_hospital
        FOREIGN KEY (hospital_id) REFERENCES hospitals (hospital_id);

UPDATE samples
SET hospital_id = (
    SELECT hospital_id FROM hospitals WHERE name = 'Demo Hospital Basel'
)
WHERE sample_id = 1;

UPDATE samples
SET hospital_id = (
    SELECT hospital_id FROM hospitals WHERE name = 'Demo Hospital Zürich'
)
WHERE sample_id = 2;