CREATE OR REPLACE TABLE sample_2_sas_translation.all_columns_frequency AS
WITH AllColumns AS (
    SELECT 'Make' AS column_name, CAST(Make AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Model' AS column_name, CAST(Model AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Type' AS column_name, CAST(Type AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Origin' AS column_name, CAST(Origin AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Drivetrain' AS column_name, CAST(Drivetrain AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'MSRP' AS column_name, CAST(MSRP AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Invoice' AS column_name, CAST(Invoice AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'EngineSize' AS column_name, CAST(EngineSize AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Cylinders' AS column_name, CAST(Cylinders AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Horsepower' AS column_name, CAST(Horsepower AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'MPG_City' AS column_name, CAST(MPG_City AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'MPG_Highway' AS column_name, CAST(MPG_Highway AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Weight' AS column_name, CAST(Weight AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Wheelbase' AS column_name, CAST(Wheelbase AS STRING) AS column_value FROM sashelp.cars
    UNION ALL
    SELECT 'Length' AS column_name, CAST(Length AS STRING) AS column_value FROM sashelp.cars
)
SELECT
    column_name,
    column_value,
    COUNT(*) AS frequency
FROM
    AllColumns
GROUP BY
    column_name,
    column_value;

CREATE OR REPLACE TABLE sample_2_sas_translation.type_origin_frequency AS
SELECT 'Type' as column_name, Type as column_value, COUNT(*) AS frequency FROM sashelp.cars GROUP BY Type
UNION ALL
SELECT 'Origin' as column_name, Origin as column_value, COUNT(*) AS frequency FROM sashelp.cars GROUP BY Origin;

CREATE OR REPLACE TABLE sample_2_sas_translation.type_origin_cross_frequency AS
SELECT Type, Origin, COUNT(*) AS frequency FROM sashelp.cars GROUP BY Type, Origin;