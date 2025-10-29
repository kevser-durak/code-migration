-- SAS Code: proc freq data=sashelp.cars;
-- This produces frequency counts for all columns in the table.
-- To replicate, run a GROUP BY query for each column. For example:
-- SELECT make, COUNT(*) FROM sashelp.cars GROUP BY make;
-- SELECT model, COUNT(*) FROM sashelp.cars GROUP BY model;

-- SAS Code: proc freq data=sashelp.cars; tables type origin;
SELECT
    type,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    type
ORDER BY
    frequency DESC;

SELECT
    origin,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    origin
ORDER BY
    frequency DESC;

-- SAS Code: proc freq data=sashelp.cars; tables type*origin;
SELECT
    type,
    origin,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    type,
    origin
ORDER BY
    type,
    origin;