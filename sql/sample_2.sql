-- SAS Step 1: PROC FREQ without a 'tables' statement produces a separate frequency count for each column in the table.
-- This is typically used for interactive analysis and does not translate to a single SQL query.
-- A query must be created for each column for which a frequency count is desired.
-- Example for the 'Make' column:
-- SELECT `Make`, COUNT(*) AS `frequency` FROM `sashelp`.`cars` GROUP BY `Make`;

-- SAS Step 2: PROC FREQ with 'tables type origin' translates to two separate queries.
SELECT `type`, COUNT(*) AS `frequency` FROM `sashelp`.`cars` GROUP BY `type`;

SELECT `origin`, COUNT(*) AS `frequency` FROM `sashelp`.`cars` GROUP BY `origin`;

-- SAS Step 3: PROC FREQ with 'tables type*origin' translates to a single query grouping by both columns.
SELECT `type`, `origin`, COUNT(*) AS `frequency` FROM `sashelp`.`cars` GROUP BY `type`, `origin`;

