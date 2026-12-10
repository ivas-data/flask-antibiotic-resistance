USE antibiotic_resistance;

-- ChEBI records for the three new antibiotics
INSERT INTO antibiotic_chebi
    (antibiotic_id, chebi_id, chebi_name, molecular_formula, source_url)
VALUES
    (4, 'CHEBI:29007', 'ceftriaxone', 'C18H18N8O7S3',
     'https://www.ebi.ac.uk/chebi/CHEBI:29007'),
    (5, 'CHEBI:100241', 'ciprofloxacin', 'C17H18FN3O3',
     'https://www.ebi.ac.uk/chebi/CHEBI:100241'),
    (6, 'CHEBI:28001', 'vancomycin', 'C66H75Cl2N9O24',
     'https://www.ebi.ac.uk/chebi/CHEBI:28001');