BEGIN
    DECLARE dynamic_freq_sql STRING;
    SET dynamic_freq_sql = '';

    FOR record IN (
        SELECT column_name
        FROM sashelp.INFORMATION_SCHEMA.COLUMNS
        WHERE table_name = 'cars'
          AND table_schema = 'sashelp'
    ) DO
        SET dynamic_freq_sql = dynamic_freq_sql ||
            'SELECT \\'' || record.column_name || '\\' AS variable, ' ||
            'CAST(' || record.column_name || ' AS STRING) AS value, ' ||
            'COUNT(*) AS frequency ' ||
            'FROM sashelp.cars GROUP BY 1, 2 UNION ALL ';
    END FOR;

    IF LENGTH(dynamic_freq_sql) > 0 THEN
        SET dynamic_freq_sql = SUBSTR(dynamic_freq_sql, 1, LENGTH(dynamic_freq_sql) - LENGTH(' UNION ALL '));
        EXECUTE IMMEDIATE dynamic_freq_sql;
    ELSE
        SELECT 'No columns found for frequency analysis in sashelp.cars.' AS message;
END;

;

SELECT
    'type' AS variable,
    CAST(type AS STRING) AS value,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    1, 2

UNION ALL

SELECT
    'origin' AS variable,
    CAST(origin AS STRING) AS value,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    1, 2;

;

SELECT
    type,
    origin,
    COUNT(*) AS frequency
FROM
    sashelp.cars
GROUP BY
    type,
    origin;