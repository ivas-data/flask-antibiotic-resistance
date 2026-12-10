USE antibiotic_resistance;

-- Add six demo hospitals. Basel and Zürich already exist.
INSERT INTO hospitals (name, city, latitude, longitude)
VALUES
    ('Demo Hospital St. Gallen', 'St. Gallen', 47.4245, 9.3767),
    ('Demo Hospital Luzern', 'Luzern', 47.0502, 8.3093),
    ('Demo Hospital Bern', 'Bern', 46.9480, 7.4474),
    ('Demo Hospital Genf', 'Genf', 46.2044, 6.1432),
    ('Demo Hospital Lugano', 'Lugano', 46.0037, 8.9511),
    ('Demo Hospital Chur', 'Chur', 46.8499, 9.5329);

USE antibiotic_resistance;

-- Assign demo samples to hospitals
UPDATE samples SET hospital_id = 1 WHERE sample_id IN (1, 3);   -- Basel
UPDATE samples SET hospital_id = 3 WHERE sample_id IN (2, 4);   -- Zürich
UPDATE samples SET hospital_id = 5 WHERE sample_id IN (5, 6);   -- St. Gallen
UPDATE samples SET hospital_id = 6 WHERE sample_id IN (7, 8);   -- Luzern
UPDATE samples SET hospital_id = 7 WHERE sample_id IN (9, 10);  -- Bern
UPDATE samples SET hospital_id = 8 WHERE sample_id = 11;        -- Genf
UPDATE samples SET hospital_id = 9 WHERE sample_id = 12;        -- Lugano
UPDATE samples SET hospital_id = 10 WHERE sample_id IN (13, 16); -- Chur




