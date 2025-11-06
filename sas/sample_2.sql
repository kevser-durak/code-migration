CREATE OR REPLACE TABLE `class_sort_sas_translation.class_sort`
AS
SELECT *
FROM `sashelp.class`
ORDER BY `Age` ASC, `Height` DESC;