-- SAS step 1: PROC FREQ for all columns. 
-- In BigQuery, you would run a separate GROUP BY query for each column of interest.

-- SAS step 2: PROC FREQ for specific columns: type, origin
CREATE OR REPLACE TABLE cars_sas_translation.freq_type AS
SELECT
    type,
    COUNT(*) AS frequency
FROM
    `sashelp.cars`
GROUP BY
    type;

CREATE OR REPLACE TABLE cars_sas_translation.freq_origin AS
SELECT
    origin,
    COUNT(*) AS frequency
FROM
    `sashelp.cars`
GROUP BY
    origin;

-- SAS step 3: PROC FREQ for combination of columns: type * origin
CREATE OR REPLACE TABLE cars_sas_translation.freq_type_origin AS
SELECT
    type,
    origin,
    COUNT(*) AS frequency
FROM
    `sashelp.cars`
GROUP BY
    type,
    origin;