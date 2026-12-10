USE antibiotic_resistance;

-- New isolates. Samples belong to different hospitals.
INSERT INTO isolates (isolate_id, species_id, sample_id)
VALUES
    (18, 5, 5),    -- E. coli, St. Gallen
    (19, 5, 9),    -- E. coli, Bern
    (20, 6, 11),   -- A. baumannii, Genf
    (21, 7, 12),   -- E. faecium, Lugano
    (22, 3, 13),   -- K. pneumoniae, Chur
    (23, 1, 3),    -- S. aureus, Basel
    (24, 6, 4);    -- A. baumannii, Zürich

    -- New tests with known resistance patterns.
INSERT INTO resistance_test (test_id, isolate_id, antibiotic_id, test_date, result)
VALUES
    (22, 18, 4, '2026-12-08', 'Resistant'),    -- E. coli, Ceftriaxone
    (23, 18, 5, '2026-12-08', 'Resistant'),    -- E. coli, Ciprofloxacin
    (24, 18, 2, '2026-12-08', 'Susceptible'),  -- E. coli, Meropenem
    (25, 19, 4, '2026-12-08', 'Susceptible'),  -- E. coli, Ceftriaxone
    (26, 19, 5, '2026-12-08', 'Susceptible'),  -- E. coli, Ciprofloxacin
    (27, 20, 2, '2026-12-09', 'Resistant'),    -- A. baumannii, Meropenem
    (28, 20, 3, '2026-12-09', 'Resistant'),    -- A. baumannii, Imipenem
    (29, 21, 6, '2026-12-09', 'Resistant'),    -- E. faecium, Vancomycin
    (30, 22, 4, '2026-12-09', 'Resistant'),    -- K. pneumoniae, Ceftriaxone
    (31, 23, 6, '2026-12-09', 'Susceptible'),  -- S. aureus, Vancomycin
    (32, 24, 2, '2026-12-09', 'Resistant');    -- A. baumannii, Meropenem

    -- Check the result.
SELECT COUNT(*) FROM isolates;
SELECT COUNT(*) FROM resistance_test;