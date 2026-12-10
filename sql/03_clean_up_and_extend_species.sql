USE antibiotic_resistance;

-- Move isolate 17 to the original Pseudomonas aeruginosa record.
UPDATE isolates
SET species_id = 2
WHERE isolate_id = 17 AND species_id = 4;

DELETE FROM species
WHERE species_id = 4 AND species_name = 'Pseudomonas aeruginosa';

-- Add three bacterial species.
INSERT INTO species (species_id, species_name)
VALUES
    (5, 'Escherichia coli'),
    (6, 'Acinetobacter baumannii'),
    (7, 'Enterococcus faecium');

-- Add three antibiotics.
INSERT INTO antibiotics (antibiotic_id, antibiotic_name)
VALUES
    (4, 'Ceftriaxone'),
    (5, 'Ciprofloxacin'),
    (6, 'Vancomycin');

-- Check the result.
SELECT * FROM species;
SELECT * FROM antibiotics;
SELECT isolate_id, species_id FROM isolates WHERE isolate_id = 17;