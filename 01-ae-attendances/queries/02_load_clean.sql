--Convert period column from text to date format
ALTER TABLE ae_monthly 
ALTER COLUMN period TYPE DATE 
USING to_date(split_part(period, '-', 2) || ' ' || split_part(period, '-', 3), 'Month YYYY');