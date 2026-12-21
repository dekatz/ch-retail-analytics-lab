-- Distinct values per column (cardinality)
SELECT COUNT(DISTINCT COLUMNS(*)) FROM read_csv('data/train.csv');   

SUMMARIZE SELECT * FROM read_csv('data/train.csv'); 