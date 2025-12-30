BEGIN
    DECLARE dynamic_query STRING DEFAULT '';
    DECLARE column_name STRING;
    DECLARE first_union BOOLEAN DEFAULT TRUE;

    FOR record IN (SELECT column_name FROM default_dataset.INFORMATION_SCHEMA.COLUMNS WHERE table_name = 'cars') DO
        SET column_name = record.column_name;
        IF NOT first_union THEN
            SET dynamic_query = dynamic_query || '\\nUNION ALL\\n';
        ELSE
            SET first_union = FALSE;
        END IF;
        SET dynamic_query = dynamic_query || FORMAT(
            \"SELECT '%s' as variable, CAST(%s AS STRING) as value, COUNT(*) as frequency FROM default_dataset.cars GROUP BY 1, 2\",
            column_name,
            column_name
        );
    END FOR;
    EXECUTE IMMEDIATE dynamic_query;
END;;\n\nSELECT\n    'type' AS variable,\n    CAST(type AS STRING) AS value,\n    COUNT(*) AS frequency\nFROM\n    default_dataset.cars\nGROUP BY\n    1, 2\n
UNION ALL\n
SELECT\n    'origin' AS variable,\n    CAST(origin AS STRING) AS value,\n    COUNT(*) AS frequency\nFROM\n    default_dataset.cars\nGROUP BY\n    1, 2;;\n
SELECT\n    'type_origin' AS variable,\n    FORMAT('type: %s, origin: %s', CAST(type AS STRING), CAST(origin AS STRING)) AS value,\n    COUNT(*) AS frequency\nFROM\n    default_dataset.cars\nGROUP BY\n    1, 2;