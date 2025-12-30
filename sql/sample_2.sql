-- Frequency counts for all columns
-- This corresponds to: proc freq data=sashelp.cars; run;
CREATE OR REPLACE TABLE sample_2_sas_translation.cars_freq_all_columns AS
WITH unpivoted_data AS (
    SELECT 'Make' as column_name, CAST(Make AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Model' as column_name, CAST(Model AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Type' as column_name, CAST(Type AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Origin' as column_name, CAST(Origin AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'DriveTrain' as column_name, CAST(DriveTrain AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'MSRP' as column_name, CAST(MSRP AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Invoice' as column_name, CAST(Invoice AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'EngineSize' as column_name, CAST(EngineSize AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Cylinders' as column_name, CAST(Cylinders AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Horsepower' as column_name, CAST(Horsepower AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'MPG_City' as column_name, CAST(MPG_City AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'MPG_Highway' as column_name, CAST(MPG_Highway AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Weight' as column_name, CAST(Weight AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Wheelbase' as column_name, CAST(Wheelbase AS STRING) as value FROM sashelp.cars UNION ALL
    SELECT 'Length' as column_name, CAST(Length AS STRING) as value FROM sashelp.cars
)
SELECT
    column_name,
    value,
    COUNT(*) AS frequency
FROM
    unpivoted_data
GROUP BY
    column_name,
    value
ORDER BY
    column_name,
    value;

-- Frequency counts for TYPE or ORIGIN
-- This corresponds to: proc freq data=sashelp.cars; tables type origin; run;
CREATE OR REPLACE TABLE sample_2_sas_translation.cars_freq_type_origin AS
SELECT
    'type' AS column_name,
    type AS value,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    type
UNION ALL
SELECT
    'origin' AS column_name,
    origin AS value,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    origin;

-- Frequency counts for combination of TYPE and ORIGIN
-- This corresponds to: proc freq data=sashelp.cars; tables type*origin; run;
CREATE OR REPLACE TABLE sample_2_sas_translation.cars_freq_type_x_origin AS
SELECT
    type,
    origin,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    type,
    origin;